# 四川省地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **249 件**。其中 240 件合计 **11,524 条**，9 件条数待核。已开始 1 件，含 1 条规则和 0 条施行日。

## 原文与 Lean 形式化

### [四川省人口与计划生育条例](https://epaper.scdaily.cn/shtml/scrb/20251207/1065239.html)

2025年11月26日第七次修正。

> 第二十四条　依法办理结婚登记的夫妻享受婚假二十日，在结婚登记前参加婚前医学检查的，增加婚假五日。
> 符合本条例规定生育子女的夫妻，除国家规定外，延长女方生育假九十日；生育第三个子女的女方，经本人申请及所在单位同意，还可以再延长生育假三十日。男方享受护理假三十日。
> 子女三周岁以下的夫妻，按照子女满周岁计算，每年分别享受累计十个工作日的育儿假。
> 婚假、生育假、护理假、育儿假期间视为出勤，工资福利待遇不受影响。县级以上地方人民政府及用人单位应当保障婚假、生育假、护理假、育儿假待遇落实。

[第 24 条 · 第二款 · 查看 Lean 形式化](四川省人口与计划生育条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def available (third applied approved : Bool) (days : Nat) : Prop :=
  days = 90 ∨ (third = true ∧ applied = true ∧ approved = true ∧ days = 90 + 30)

theorem fullExtension (third applied approved : Bool) :
    available third applied approved 120 ↔
      third = true ∧ applied = true ∧ approved = true := by
  simp [available]

example : available true true true 90 := by left; rfl
example : available true true true 120 := by simp [available]
example : ¬ available true true false 120 := by simp [available]
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [四川省人口与计划生育条例](原文/四川省人口与计划生育条例.md) | [法源](https://epaper.scdaily.cn/shtml/scrb/20251207/1065239.html) | 40 | [24](四川省人口与计划生育条例.lean#L15) |
| [中国（四川）自由贸易试验区条例](原文/中国（四川）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410) | 60 | — |
| [四川天府新区条例](原文/四川天府新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b) | 53 | — |
| [四川省《中华人民共和国中小企业促进法》实施办法](原文/四川省《中华人民共和国中小企业促进法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed) | 58 | — |
| [四川省《中华人民共和国义务教育法》实施办法](原文/四川省《中华人民共和国义务教育法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc) | 64 | — |
| [四川省《中华人民共和国人民防空法》实施办法](原文/四川省《中华人民共和国人民防空法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288224113b3d) | 待核 | — |
| [四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法](原文/四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8) | 60 | — |
| [四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法](原文/四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d) | 61 | — |
| [四川省《中华人民共和国公路法》实施办法](原文/四川省《中华人民共和国公路法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca) | 55 | — |
| [四川省《中华人民共和国农业技术推广法》实施办法](原文/四川省《中华人民共和国农业技术推广法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398) | 35 | — |
| [四川省《中华人民共和国农村土地承包法》实施办法](原文/四川省《中华人民共和国农村土地承包法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95) | 54 | — |
| [四川省《中华人民共和国农民专业合作社法》实施办法](原文/四川省《中华人民共和国农民专业合作社法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1) | 39 | — |
| [四川省《中华人民共和国动物防疫法》实施办法](原文/四川省《中华人民共和国动物防疫法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b) | 43 | — |
| [四川省《中华人民共和国反恐怖主义法》实施办法](原文/四川省《中华人民共和国反恐怖主义法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb) | 44 | — |
| [四川省《中华人民共和国台湾同胞投资保护法》实施办法](原文/四川省《中华人民共和国台湾同胞投资保护法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641) | 26 | — |
| [四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法](原文/四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec) | 98 | — |
| [四川省《中华人民共和国土地管理法》实施办法](原文/四川省《中华人民共和国土地管理法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9) | 80 | — |
| [四川省《中华人民共和国城市居民委员会组织法》实施办法](原文/四川省《中华人民共和国城市居民委员会组织法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6) | 34 | — |
| [四川省《中华人民共和国妇女权益保障法》实施办法](原文/四川省《中华人民共和国妇女权益保障法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0) | 48 | — |
| [四川省《中华人民共和国工会法》实施办法](原文/四川省《中华人民共和国工会法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b) | 62 | — |
| [四川省《中华人民共和国归侨侨眷权益保护法》实施办法](原文/四川省《中华人民共和国归侨侨眷权益保护法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1) | 22 | — |
| [四川省《中华人民共和国教师法》实施办法](原文/四川省《中华人民共和国教师法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4) | 48 | — |
| [四川省《中华人民共和国文物保护法》实施办法](原文/四川省《中华人民共和国文物保护法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9) | 35 | — |
| [四川省《中华人民共和国村民委员会组织法》实施办法](原文/四川省《中华人民共和国村民委员会组织法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361) | 44 | — |
| [四川省《中华人民共和国残疾人保障法》实施办法](原文/四川省《中华人民共和国残疾人保障法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58) | 52 | — |
| [四川省《中华人民共和国母婴保健法》实施办法](原文/四川省《中华人民共和国母婴保健法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802) | 47 | — |
| [四川省《中华人民共和国民办教育促进法》实施办法](原文/四川省《中华人民共和国民办教育促进法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be) | 34 | — |
| [四川省《中华人民共和国气象法》实施办法](原文/四川省《中华人民共和国气象法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1) | 34 | — |
| [四川省《中华人民共和国水土保持法》实施办法](原文/四川省《中华人民共和国水土保持法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7) | 41 | — |
| [四川省《中华人民共和国水法》实施办法](原文/四川省《中华人民共和国水法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f) | 48 | — |
| [四川省《中华人民共和国渔业法》实施办法](原文/四川省《中华人民共和国渔业法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66) | 42 | — |
| [四川省《中华人民共和国矿山安全法》实施办法](原文/四川省《中华人民共和国矿山安全法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610) | 33 | — |
| [四川省《中华人民共和国节约能源法》实施办法](原文/四川省《中华人民共和国节约能源法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c) | 43 | — |
| [四川省《中华人民共和国草原法》实施办法](原文/四川省《中华人民共和国草原法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866) | 29 | — |
| [四川省《中华人民共和国道路交通安全法》实施办法](原文/四川省《中华人民共和国道路交通安全法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3) | 79 | — |
| [四川省《中华人民共和国野生动物保护法》实施办法](原文/四川省《中华人民共和国野生动物保护法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff) | 43 | — |
| [四川省《中华人民共和国防沙治沙法》实施办法](原文/四川省《中华人民共和国防沙治沙法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7) | 25 | — |
| [四川省《中华人民共和国防洪法》实施办法](原文/四川省《中华人民共和国防洪法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93) | 33 | — |
| [四川省《中华人民共和国集会游行示威法》实施办法](原文/四川省《中华人民共和国集会游行示威法》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c) | 23 | — |
| [四川省三星堆遗址保护条例](原文/四川省三星堆遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4) | 44 | — |
| [四川省专业技术人员继续教育条例](原文/四川省专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f) | 20 | — |
| [四川省专利保护条例](原文/四川省专利保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3) | 53 | — |
| [四川省世界遗产保护条例](原文/四川省世界遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6) | 46 | — |
| [四川省中医药条例](原文/四川省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641) | 61 | — |
| [四川省乡村振兴促进条例](原文/四川省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49) | 71 | — |
| [四川省乡镇人民代表大会主席团工作条例](原文/四川省乡镇人民代表大会主席团工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617) | 13 | — |
| [四川省交通运输综合行政执法条例](原文/四川省交通运输综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf) | 42 | — |
| [四川省产品质量监督管理条例](原文/四川省产品质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9) | 40 | — |
| [四川省人民代表大会代表建议、批评和意见工作条例](原文/四川省人民代表大会代表建议、批评和意见工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c) | 45 | — |
| [四川省人民代表大会及其常务委员会立法条例](原文/四川省人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157) | 87 | — |
| [四川省人民代表大会常务委员会任免国家机关工作人员条例](原文/四川省人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674) | 36 | — |
| [四川省人民代表大会常务委员会关于促进全民阅读的决定](原文/四川省人民代表大会常务委员会关于促进全民阅读的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b7ae5850) | 待核 | — |
| [四川省人民代表大会常务委员会关于制止和查处违法建设的决定](原文/四川省人民代表大会常务委员会关于制止和查处违法建设的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821541a630f) | 待核 | — |
| [四川省人民代表大会常务委员会关于加快实施创新驱动发展战略的决定](原文/四川省人民代表大会常务委员会关于加快实施创新驱动发展战略的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128143ab454d9) | 待核 | — |
| [四川省人民代表大会常务委员会关于四川省监察委员会副主任、委员任免及主任、副主任、委员宪法宣誓有关事项的决定](原文/四川省人民代表大会常务委员会关于四川省监察委员会副主任、委员任免及主任、副主任、委员宪法宣誓有关事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e29b37183) | 待核 | — |
| [四川省人民代表大会常务委员会关于政府规章设定罚款限额的规定](原文/四川省人民代表大会常务委员会关于政府规章设定罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287e68bf38f9) | 4 | — |
| [四川省人民代表大会常务委员会关于省人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定](原文/四川省人民代表大会常务委员会关于省人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f657709d12ef) | 待核 | — |
| [四川省人民代表大会常务委员会组成人员守则](原文/四川省人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266268fe1063) | 18 | — |
| [四川省人民代表大会常务委员会讨论决定重大事项的规定](原文/四川省人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac) | 22 | — |
| [四川省人民代表大会常务委员会议事规则](原文/四川省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41) | 53 | — |
| [四川省人民代表大会议事规则](原文/四川省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df) | 77 | — |
| [四川省人民调解条例](原文/四川省人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f) | 40 | — |
| [四川省价格管理条例](原文/四川省价格管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf) | 50 | — |
| [四川省企业和企业经营者权益保护条例](原文/四川省企业和企业经营者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45) | 28 | — |
| [四川省企业技术创新条例](原文/四川省企业技术创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624) | 29 | — |
| [四川省企业负担监督管理条例](原文/四川省企业负担监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda) | 20 | — |
| [四川省优化营商环境条例](原文/四川省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85) | 77 | — |
| [四川省传统村落保护条例](原文/四川省传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e) | 50 | — |
| [四川省体育条例](原文/四川省体育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992) | 60 | — |
| [四川省供销合作社条例](原文/四川省供销合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c) | 48 | — |
| [四川省促进川菜发展条例](原文/四川省促进川菜发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b) | 29 | — |
| [四川省促进科技成果转化条例](原文/四川省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6) | 80 | — |
| [四川省保护和奖励见义勇为条例](原文/四川省保护和奖励见义勇为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6) | 33 | — |
| [四川省全民健身条例](原文/四川省全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f) | 44 | — |
| [四川省公共图书馆条例](原文/四川省公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9) | 56 | — |
| [四川省公共文化服务保障条例](原文/四川省公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a) | 67 | — |
| [四川省公共法律服务条例](原文/四川省公共法律服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6) | 62 | — |
| [四川省公共消防设施条例](原文/四川省公共消防设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833) | 28 | — |
| [四川省公墓管理条例](原文/四川省公墓管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4) | 30 | — |
| [四川省公民旁听省人民代表大会及其常务委员会会议规定](原文/四川省公民旁听省人民代表大会及其常务委员会会议规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0b8104325fc) | 11 | — |
| [四川省公民献血条例](原文/四川省公民献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41) | 28 | — |
| [四川省养老服务条例](原文/四川省养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f) | 78 | — |
| [四川省内部审计条例](原文/四川省内部审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2) | 43 | — |
| [四川省军事设施保护条例](原文/四川省军事设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8) | 27 | — |
| [四川省农业机械化促进条例](原文/四川省农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861) | 53 | — |
| [四川省农作物种子管理条例](原文/四川省农作物种子管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd) | 38 | — |
| [四川省农村公路条例](原文/四川省农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01) | 71 | — |
| [四川省农村扶贫开发条例](原文/四川省农村扶贫开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082) | 61 | — |
| [四川省农村机电提灌管理条例](原文/四川省农村机电提灌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53) | 46 | — |
| [四川省农村能源条例](原文/四川省农村能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fc7fe4668) | 待核 | — |
| [四川省农村集体经济组织条例](原文/四川省农村集体经济组织条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1) | 50 | — |
| [四川省农药管理条例](原文/四川省农药管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b) | 42 | — |
| [四川省劳动和社会保障监察条例](原文/四川省劳动和社会保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808) | 28 | — |
| [四川省医疗机构管理条例](原文/四川省医疗机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3) | 79 | — |
| [四川省华侨捐赠条例](原文/四川省华侨捐赠条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f) | 28 | — |
| [四川省华侨权益保护条例](原文/四川省华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42) | 38 | — |
| [四川省反不正当竞争条例](原文/四川省反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669) | 32 | — |
| [四川省反间谍安全防范条例](原文/四川省反间谍安全防范条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0) | 35 | — |
| [四川省古树名木保护条例](原文/四川省古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576) | 45 | — |
| [四川省古籍保护利用条例](原文/四川省古籍保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d) | 34 | — |
| [四川省司法鉴定管理条例](原文/四川省司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6) | 58 | — |
| [四川省各级人民代表大会常务委员会规范性文件备案审查条例](原文/四川省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86) | 63 | — |
| [四川省嘉陵江流域生态环境保护条例](原文/四川省嘉陵江流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42) | 107 | — |
| [四川省固体废物污染防治条例](原文/四川省固体废物污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8) | 54 | — |
| [四川省国家投资工程建设项目招标投标条例](原文/四川省国家投资工程建设项目招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242) | 52 | — |
| [四川省国有土地上房屋征收与补偿条例](原文/四川省国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c) | 57 | — |
| [四川省土地监察条例](原文/四川省土地监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1) | 32 | — |
| [四川省土壤污染防治条例](原文/四川省土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c) | 70 | — |
| [四川省地方志工作条例](原文/四川省地方志工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d) | 26 | — |
| [四川省地方金融监督管理条例](原文/四川省地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006) | 45 | — |
| [四川省地质灾害防治条例](原文/四川省地质灾害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f) | 65 | — |
| [四川省地质环境管理条例](原文/四川省地质环境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7) | 39 | — |
| [四川省城乡环境综合治理条例](原文/四川省城乡环境综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678) | 72 | — |
| [四川省城乡规划条例](原文/四川省城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799) | 90 | — |
| [四川省城市供水条例](原文/四川省城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa) | 57 | — |
| [四川省城市园林绿化条例](原文/四川省城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772) | 46 | — |
| [四川省城市居民委员会选举条例](原文/四川省城市居民委员会选举条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72) | 51 | — |
| [四川省城市管理综合行政执法条例](原文/四川省城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c) | 45 | — |
| [四川省城镇排水与污水处理条例](原文/四川省城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d) | 45 | — |
| [四川省基层法律服务条例](原文/四川省基层法律服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657) | 38 | — |
| [四川省大中型水利水电工程移民工作条例](原文/四川省大中型水利水电工程移民工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607) | 60 | — |
| [四川省大气污染防治条例](原文/四川省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809) | 81 | — |
| [四川省大熊猫国家公园管理条例](原文/四川省大熊猫国家公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb) | 66 | — |
| [四川省天然林保护条例](原文/四川省天然林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7) | 45 | — |
| [四川省失业保险条例](原文/四川省失业保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785) | 42 | — |
| [四川省安全生产条例](原文/四川省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718) | 85 | — |
| [四川省宗教事务条例](原文/四川省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e) | 79 | — |
| [四川省宪法宣誓制度实施办法](原文/四川省宪法宣誓制度实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa) | 17 | — |
| [四川省家庭农场促进条例](原文/四川省家庭农场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48) | 28 | — |
| [四川省家庭教育促进条例](原文/四川省家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260) | 30 | — |
| [四川省射钉器材安全管理条例](原文/四川省射钉器材安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b) | 22 | — |
| [四川省就业创业促进条例](原文/四川省就业创业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa) | 60 | — |
| [四川省川剧保护传承条例](原文/四川省川剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29) | 34 | — |
| [四川省工伤保险条例](原文/四川省工伤保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187) | 49 | — |
| [四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例](原文/四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471) | 18 | — |
| [四川省广播电视管理条例](原文/四川省广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282) | 43 | — |
| [四川省建筑管理条例](原文/四川省建筑管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe) | 55 | — |
| [四川省建设工程勘察设计管理条例](原文/四川省建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c) | 38 | — |
| [四川省开发区条例](原文/四川省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b) | 48 | — |
| [四川省征兵工作条例](原文/四川省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181) | 37 | — |
| [四川省志愿服务条例](原文/四川省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9) | 41 | — |
| [四川省技术市场条例](原文/四川省技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722) | 22 | — |
| [四川省推进科技创新中心建设条例](原文/四川省推进科技创新中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d) | 24 | — |
| [四川省政务服务条例](原文/四川省政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606) | 36 | — |
| [四川省政府投资建设项目审计条例](原文/四川省政府投资建设项目审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4) | 35 | — |
| [四川省教育督导条例](原文/四川省教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab) | 38 | — |
| [四川省散装水泥管理条例](原文/四川省散装水泥管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5) | 31 | — |
| [四川省数据条例](原文/四川省数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e) | 70 | — |
| [四川省旅游条例](原文/四川省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61) | 85 | — |
| [四川省未成年人保护条例](原文/四川省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14) | 107 | — |
| [四川省机关运行保障条例](原文/四川省机关运行保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0) | 60 | — |
| [四川省村务公开条例](原文/四川省村务公开条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b) | 26 | — |
| [四川省村民委员会选举条例](原文/四川省村民委员会选举条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64) | 53 | — |
| [四川省村镇供水条例](原文/四川省村镇供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab) | 55 | — |
| [四川省村镇规划建设管理条例](原文/四川省村镇规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b) | 54 | — |
| [四川省林木种子条例](原文/四川省林木种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f) | 32 | — |
| [四川省标准化监督管理条例](原文/四川省标准化监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4) | 31 | — |
| [四川省档案条例](原文/四川省档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908) | 49 | — |
| [四川省森林公园管理条例](原文/四川省森林公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882) | 26 | — |
| [四川省森林防火条例](原文/四川省森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794) | 48 | — |
| [四川省植物检疫条例](原文/四川省植物检疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c) | 44 | — |
| [四川省殡葬管理条例](原文/四川省殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d) | 42 | — |
| [四川省民族团结进步条例](原文/四川省民族团结进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03) | 75 | — |
| [四川省民族自治地方自治条例和单行条例报批程序规定](原文/四川省民族自治地方自治条例和单行条例报批程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d) | 15 | — |
| [四川省民用机场净空及电磁环境保护条例](原文/四川省民用机场净空及电磁环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b) | 29 | — |
| [四川省气象灾害防御条例](原文/四川省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974) | 50 | — |
| [四川省水上交通安全管理条例](原文/四川省水上交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d) | 67 | — |
| [四川省水利工程管理条例](原文/四川省水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d) | 60 | — |
| [四川省水文条例](原文/四川省水文条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0) | 40 | — |
| [四川省水资源条例](原文/四川省水资源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81) | 58 | — |
| [四川省水路交通管理条例](原文/四川省水路交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e) | 52 | — |
| [四川省沱江流域水环境保护条例](原文/四川省沱江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb) | 62 | — |
| [四川省河湖长制条例](原文/四川省河湖长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85) | 43 | — |
| [四川省河道采砂管理条例](原文/四川省河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a) | 43 | — |
| [四川省法律援助条例](原文/四川省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a) | 20 | — |
| [四川省泸沽湖保护条例](原文/四川省泸沽湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675) | 72 | — |
| [四川省测绘管理条例](原文/四川省测绘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c) | 51 | — |
| [四川省消毒管理条例](原文/四川省消毒管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128853a363d23) | 待核 | — |
| [四川省消费者权益保护条例](原文/四川省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33) | 74 | — |
| [四川省消防条例](原文/四川省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7) | 76 | — |
| [四川省涉及国家安全事项的建设项目管理条例](原文/四川省涉及国家安全事项的建设项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b) | 25 | — |
| [四川省涉案财物价格鉴证管理条例](原文/四川省涉案财物价格鉴证管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a) | 28 | — |
| [四川省港口管理条例](原文/四川省港口管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb) | 45 | — |
| [四川省湿地保护条例](原文/四川省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db) | 48 | — |
| [四川省烟草专卖条例](原文/四川省烟草专卖条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d) | 34 | — |
| [四川省燃气管理条例](原文/四川省燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a) | 70 | — |
| [四川省爱国卫生与健康促进条例](原文/四川省爱国卫生与健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f) | 63 | — |
| [四川省物业管理条例](原文/四川省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18) | 106 | — |
| [四川省环境保护条例](原文/四川省环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4) | 92 | — |
| [四川省现代农业园区条例](原文/四川省现代农业园区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c) | 36 | — |
| [四川省生态环境影响评价条例](原文/四川省生态环境影响评价条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7) | 35 | — |
| [四川省电信设施建设和保护条例](原文/四川省电信设施建设和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101) | 45 | — |
| [四川省电力设施保护和供用电秩序维护条例](原文/四川省电力设施保护和供用电秩序维护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8) | 56 | — |
| [四川省电梯安全条例](原文/四川省电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6) | 58 | — |
| [四川省盐业管理条例](原文/四川省盐业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40) | 22 | — |
| [四川省知识产权促进和保护条例](原文/四川省知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d) | 65 | — |
| [四川省矿产资源管理条例](原文/四川省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7) | 48 | — |
| [四川省社会保障卡一卡通条例](原文/四川省社会保障卡一卡通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2) | 24 | — |
| [四川省社会信用条例](原文/四川省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c) | 66 | — |
| [四川省禁毒条例](原文/四川省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf) | 51 | — |
| [四川省科学技术普及条例](原文/四川省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130) | 41 | — |
| [四川省科学技术进步条例](原文/四川省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de) | 64 | — |
| [四川省粮食安全保障条例](原文/四川省粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7e963c4f06) | 待核 | — |
| [四川省精神卫生条例](原文/四川省精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d) | 31 | — |
| [四川省纠纷多元化解条例](原文/四川省纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624) | 49 | — |
| [四川省红十字会条例](原文/四川省红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541) | 52 | — |
| [四川省红色资源保护传承条例](原文/四川省红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0) | 55 | — |
| [四川省统计管理条例](原文/四川省统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc) | 45 | — |
| [四川省绿化条例](原文/四川省绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209) | 54 | — |
| [四川省群众义务消防条例](原文/四川省群众义务消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a) | 20 | — |
| [四川省老年人权益保障条例](原文/四川省老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843) | 66 | — |
| [四川省老鹰水库饮用水水源保护条例](原文/四川省老鹰水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6) | 49 | — |
| [四川省职业教育条例](原文/四川省职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8) | 74 | — |
| [四川省职工代表大会条例](原文/四川省职工代表大会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4) | 30 | — |
| [四川省自然保护区管理条例](原文/四川省自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39) | 37 | — |
| [四川省航道条例](原文/四川省航道条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153) | 42 | — |
| [四川省蚕种管理条例](原文/四川省蚕种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f) | 41 | — |
| [四川省行政执法监督条例](原文/四川省行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee) | 50 | — |
| [四川省计量监督管理条例](原文/四川省计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376) | 40 | — |
| [四川省财会监督条例](原文/四川省财会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950) | 30 | — |
| [四川省财政收支审计条例](原文/四川省财政收支审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3) | 35 | — |
| [四川省质量促进条例](原文/四川省质量促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2) | 46 | — |
| [四川省赤水河流域保护条例](原文/四川省赤水河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670) | 73 | — |
| [四川省辐射污染防治条例](原文/四川省辐射污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820) | 58 | — |
| [四川省通用航空条例](原文/四川省通用航空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6) | 46 | — |
| [四川省道路运输条例](原文/四川省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a) | 72 | — |
| [四川省邮政条例](原文/四川省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a) | 52 | — |
| [四川省都江堰水利工程管理条例](原文/四川省都江堰水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8) | 48 | — |
| [四川省酒类管理条例](原文/四川省酒类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff) | 46 | — |
| [四川省野生植物保护条例](原文/四川省野生植物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474) | 24 | — |
| [四川省铁路安全管理条例](原文/四川省铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb) | 56 | — |
| [四川省长江水源涵养保护条例](原文/四川省长江水源涵养保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7) | 36 | — |
| [四川省长江防护林体系管理条例](原文/四川省长江防护林体系管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6) | 50 | — |
| [四川省阆中古城保护条例](原文/四川省阆中古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3) | 45 | — |
| [四川省防灾避险人员安全转移若干规定](原文/四川省防灾避险人员安全转移若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406164da8204b) | 18 | — |
| [四川省防震减灾条例](原文/四川省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3) | 70 | — |
| [四川省集体合同条例](原文/四川省集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9) | 44 | — |
| [四川省非物质文化遗产条例](原文/四川省非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39) | 63 | — |
| [四川省非税收入征收管理条例](原文/四川省非税收入征收管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce) | 43 | — |
| [四川省预算审查监督条例](原文/四川省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026) | 68 | — |
| [四川省预防控制狂犬病条例](原文/四川省预防控制狂犬病条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc) | 23 | — |
| [四川省风景名胜区条例](原文/四川省风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a) | 51 | — |
| [四川省食品安全条例](原文/四川省食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6) | 111 | — |
| [四川省饮用水水源保护管理条例](原文/四川省饮用水水源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40) | 47 | — |
| [四川省高标准农田建设管理条例](原文/四川省高标准农田建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2) | 38 | — |
| [四川省高速公路条例](原文/四川省高速公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf) | 63 | — |
| [宜宾三江新区条例](原文/宜宾三江新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c) | 46 | — |
| [成都东部新区条例](原文/成都东部新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b) | 65 | — |
| [成都国家自主创新示范区条例](原文/成都国家自主创新示范区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7) | 56 | — |
