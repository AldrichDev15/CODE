//PROBLEM: https://atcoder.jp/contests/abc486/tasks/abc486_a
//
//DOC:
#include <bits/stdc++.h>

int main() {
    std::string N;
    int S;

    std::cin >> S;
    std::cin >> N;

    for (int i = 0; i < S; i++) {
        if (N[i]=='A'){
            std::cout << "Alpha";
        } else if (N[i]=='B') {
            std::cout << "Bravo";
        } else {
            std::cout << "Charlie";
        }
        if (i != S-1) {
            std::cout << " ";
        }
    }
}