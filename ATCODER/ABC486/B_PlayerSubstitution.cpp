//PROBLEM: https://atcoder.jp/contests/abc486/tasks/abc486_b
//
//DOC:
#include <bits/stdc++.h>

int main() {
    int N, M;
    std::cin >> N >> M;

    std::vector<int> A(N);
    for (int i = 0; i < N; i++) {
        std::cin >> A[i];
    }
    
    for (int i = 0; i < M; i++) {
        int Xi, Yi;
        std::cin >> Xi >> Yi;

        auto it = std::find(A.begin(), A.end(), Xi);
        if (it != A.end()) {
            *it = Yi;
        }
    }

    std::sort(A.begin(), A.end());
    
    for (int i = 0; i < N; i++) {
        std::cout << A[i] << " ";
    }
    std::cout << std::endl;
}