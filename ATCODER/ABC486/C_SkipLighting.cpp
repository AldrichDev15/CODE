// PROBLEM: https://atcoder.jp/contests/abc486/tasks/abc486_c
//
// DOC: 
#include <bits/stdc++.h>

int main() {
    int N, K;
    std::string S;

    std::cin >> N >> K;
    std::cin >> S;

    int ops = 0;
    std::string S_aux(N, '.');

    for(int i = 0; i < N; i++) {
        if(S[i] == 'o' && S_aux[i] == '.') {
            for(int j=i; j<N; j+=K) {
                if(S[j] == 'o' && S_aux[j] == '.') {
                    S_aux[j] = 'o';
                }
                else if(S[j] == '.') {
                    break;
                }
            }
            ops++;    
        }
    }
    std::cout << ops << std::endl;
}