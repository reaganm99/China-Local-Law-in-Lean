import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第二条（节选）　三井冈山风景名胜区的规划、保护、利用和管理适用本条例。
直接适用与事项核对
-/
def check_764ab554921e_2 : Rule :=
  ⟨none, "三井冈山风景名胜区的规划、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_764ab554921e_2 (e : Evidence) :
    review check_764ab554921e_2 e = expected check_764ab554921e_2 ↔ applies check_764ab554921e_2 e :=
  conclusion_iff check_764ab554921e_2 e
example : tests check_764ab554921e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第二十七条（节选）　各市、县、市辖区人民代表大会常务委员会人事任免工作，可参照本办法执行。
可选参照与事项核对
-/
def check_ee171fc82013_27 : Rule :=
  ⟨none, "各市、县、市辖区人民代表大会常务委员会人事任免工作", .optional, "本办法执行", false⟩
theorem rule_ee171fc82013_27 (e : Evidence) :
    review check_ee171fc82013_27 e = expected check_ee171fc82013_27 ↔ applies check_ee171fc82013_27 e :=
  conclusion_iff check_ee171fc82013_27 e
example : tests check_ee171fc82013_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第四十七条（节选）　本省行政区域内的民办非企业单位及其工会参照本条例执行。
参照执行与事项核对
-/
def check_12f2dd1ceadb_47 : Rule :=
  ⟨some "本省行政区域内", "的民办非企业单位及其工会", .byReference, "本条例执行", false⟩
theorem rule_12f2dd1ceadb_47 (e : Evidence) :
    review check_12f2dd1ceadb_47 e = expected check_12f2dd1ceadb_47 ↔ applies check_12f2dd1ceadb_47 e :=
  conclusion_iff check_12f2dd1ceadb_47 e
example : tests check_12f2dd1ceadb_47 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第四十二条（节选）　实行企业化管理的事业单位、民办非企业单位、个体经济组织开展工资集体协商，参照本条例执行。
参照执行与事项核对
-/
def check_835ef11d152a_42 : Rule :=
  ⟨none, "实行企业化管理的事业单位、民办非企业单位、个体经济组织开展工资集体协商", .byReference, "本条例执行", false⟩
theorem rule_835ef11d152a_42 (e : Evidence) :
    review check_835ef11d152a_42 e = expected check_835ef11d152a_42 ↔ applies check_835ef11d152a_42 e :=
  conclusion_iff check_835ef11d152a_42 e
example : tests check_835ef11d152a_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第二十九条（节选）　实行企业化管理的事业单位、农民专业合作社、个体工商户合法权益的保护，参照本条例执行。
参照执行与事项核对
-/
def check_0b1dfaaef8bd_29 : Rule :=
  ⟨none, "实行企业化管理的事业单位、农民专业合作社、个体工商户合法权益的保护", .byReference, "本条例执行", false⟩
theorem rule_0b1dfaaef8bd_29 (e : Evidence) :
    review check_0b1dfaaef8bd_29 e = expected check_0b1dfaaef8bd_29 ↔ applies check_0b1dfaaef8bd_29 e :=
  conclusion_iff check_0b1dfaaef8bd_29 e
example : tests check_0b1dfaaef8bd_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第三十三条（节选）　对违法增加个体工商户负担行为的监督管理，参照本条例执行。
参照执行与事项核对
-/
def check_9c6fca3bdf23_33 : Rule :=
  ⟨none, "对违法增加个体工商户负担行为的监督管理", .byReference, "本条例执行", false⟩
theorem rule_9c6fca3bdf23_33 (e : Evidence) :
    review check_9c6fca3bdf23_33 e = expected check_9c6fca3bdf23_33 ↔ applies check_9c6fca3bdf23_33 e :=
  conclusion_iff check_9c6fca3bdf23_33 e
example : tests check_9c6fca3bdf23_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第五十五条（节选）　本省行政区域内传统村落以外传统建筑的保护与利用，参照本条例执行。
参照执行与事项核对
-/
def check_ec49ceb88006_55 : Rule :=
  ⟨some "本省行政区域内", "传统村落以外传统建筑的保护与利用", .byReference, "本条例执行", false⟩
theorem rule_ec49ceb88006_55 (e : Evidence) :
    review check_ec49ceb88006_55 e = expected check_ec49ceb88006_55 ↔ applies check_ec49ceb88006_55 e :=
  conclusion_iff check_ec49ceb88006_55 e
example : tests check_ec49ceb88006_55 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省保护人民代表大会代表人身自由的规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920a9d7e8d243d
原文节选
第二条（节选）　本规定适用于对本省各级人民代表大会代表人身自由的保护。
直接适用与事项核对
-/
def check_884a6399b243_2 : Rule :=
  ⟨none, "对本省各级人民代表大会代表人身自由的保护", .direct, "本规定", false⟩
theorem rule_884a6399b243_2 (e : Evidence) :
    review check_884a6399b243_2 e = expected check_884a6399b243_2 ↔ applies check_884a6399b243_2 e :=
  conclusion_iff check_884a6399b243_2 e
example : tests check_884a6399b243_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第十八条（节选）　港澳同胞、台湾同胞、华侨和外国人举报的，适用本条例。
直接适用与事项核对
-/
def check_a748fcf009d4_18 : Rule :=
  ⟨none, "港澳同胞、台湾同胞、华侨和外国人举报的", .direct, "本条例", false⟩
theorem rule_a748fcf009d4_18 (e : Evidence) :
    review check_a748fcf009d4_18 e = expected check_a748fcf009d4_18 ↔ applies check_a748fcf009d4_18 e :=
  conclusion_iff check_a748fcf009d4_18 e
example : tests check_a748fcf009d4_18 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第二十七条（节选）　共生、伴生的保护性矿种，其矿产品的运输、收购、销售适用本条例。
直接适用与事项核对
-/
def check_8c0f1066c9fe_27 : Rule :=
  ⟨none, "共生、伴生的保护性矿种，其矿产品的运输、收购、销售", .direct, "本条例", false⟩
theorem rule_8c0f1066c9fe_27 (e : Evidence) :
    review check_8c0f1066c9fe_27 e = expected check_8c0f1066c9fe_27 ↔ applies check_8c0f1066c9fe_27 e :=
  conclusion_iff check_8c0f1066c9fe_27 e
example : tests check_8c0f1066c9fe_27 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第五十三条（节选）　村道和林区公路的路政管理参照本条例执行。
参照执行与事项核对
-/
def check_ce5dd1c93fb7_53 : Rule :=
  ⟨none, "村道和林区公路的路政管理", .byReference, "本条例执行", false⟩
theorem rule_ce5dd1c93fb7_53 (e : Evidence) :
    review check_ce5dd1c93fb7_53 e = expected check_ce5dd1c93fb7_53 ↔ applies check_ce5dd1c93fb7_53 e :=
  conclusion_iff check_ce5dd1c93fb7_53 e
example : tests check_ce5dd1c93fb7_53 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第四十一条（节选）　城市规划区以外国有土地使用权的管理，参照本条例执行。
参照执行与事项核对
-/
def check_0a05f7f7fd9a_41 : Rule :=
  ⟨none, "城市规划区以外国有土地使用权的管理", .byReference, "本条例执行", false⟩
theorem rule_0a05f7f7fd9a_41 (e : Evidence) :
    review check_0a05f7f7fd9a_41 e = expected check_0a05f7f7fd9a_41 ↔ applies check_0a05f7f7fd9a_41 e :=
  conclusion_iff check_0a05f7f7fd9a_41 e
example : tests check_0a05f7f7fd9a_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第五十六条（节选）　本省行政区域内非生产经营单位涉及安全生产活动的，参照本条例执行。
参照执行与事项核对
-/
def check_3dc590c7f321_56 : Rule :=
  ⟨some "本省行政区域内", "非生产经营单位涉及安全生产活动的", .byReference, "本条例执行", false⟩
theorem rule_3dc590c7f321_56 (e : Evidence) :
    review check_3dc590c7f321_56 e = expected check_3dc590c7f321_56 ↔ applies check_3dc590c7f321_56 e :=
  conclusion_iff check_3dc590c7f321_56 e
example : tests check_3dc590c7f321_56 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第五十三条（节选）　辖有农村土地的城市居民委员会、国有垦殖场、国有林场、国有园艺场发包土地的，参照本办法执行。
参照执行与事项核对
-/
def check_e091b4510f99_53 : Rule :=
  ⟨none, "辖有农村土地的城市居民委员会、国有垦殖场、国有林场、国有园艺场发包土地的", .byReference, "本办法执行", false⟩
theorem rule_e091b4510f99_53 (e : Evidence) :
    review check_e091b4510f99_53 e = expected check_e091b4510f99_53 ↔ applies check_e091b4510f99_53 e :=
  conclusion_iff check_e091b4510f99_53 e
example : tests check_e091b4510f99_53 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第三十一条（节选）　在乡（镇）设立的居民委员会适用本办法。
直接适用与事项核对
-/
def check_cd1eb8dfc463_31 : Rule :=
  ⟨none, "在乡（镇）设立的居民委员会", .direct, "本办法", false⟩
theorem rule_cd1eb8dfc463_31 (e : Evidence) :
    review check_cd1eb8dfc463_31 e = expected check_cd1eb8dfc463_31 ↔ applies check_cd1eb8dfc463_31 e :=
  conclusion_iff check_cd1eb8dfc463_31 e
example : tests check_cd1eb8dfc463_31 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第二十七条（节选）　来本省定居的香港特别行政区、澳门特别行政区同胞及其眷属和香港特别行政区、澳门特别行政区同胞以及外籍华人在本省的眷属，对其合法权益的保护，参照本办法执行。
参照执行与事项核对
-/
def check_4fac66943432_27 : Rule :=
  ⟨none, "来本省定居的香港特别行政区、澳门特别行政区同胞及其眷属和香港特别行政区、澳门特别行政区同胞以及外籍华人在本省的眷属，对其合法权益的保护", .byReference, "本办法执行", false⟩
theorem rule_4fac66943432_27 (e : Evidence) :
    review check_4fac66943432_27 e = expected check_4fac66943432_27 ↔ applies check_4fac66943432_27 e :=
  conclusion_iff check_4fac66943432_27 e
example : tests check_4fac66943432_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第七十五条（节选）　农民购买、使用直接用于农业生产的生产资料，参照本办法执行。
参照执行与事项核对
-/
def check_35382b1984c0_75 : Rule :=
  ⟨none, "农民购买、使用直接用于农业生产的生产资料", .byReference, "本办法执行", false⟩
theorem rule_35382b1984c0_75 (e : Evidence) :
    review check_35382b1984c0_75 e = expected check_35382b1984c0_75 ↔ applies check_35382b1984c0_75 e :=
  conclusion_iff check_35382b1984c0_75 e
example : tests check_35382b1984c0_75 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第二条（节选）　本省审计机关开展审计监督活动，适用本条例。
直接适用与事项核对
-/
def check_b27ad4300a79_2 : Rule :=
  ⟨none, "本省审计机关开展审计监督活动", .direct, "本条例", false⟩
theorem rule_b27ad4300a79_2 (e : Evidence) :
    review check_b27ad4300a79_2 e = expected check_b27ad4300a79_2 ↔ applies check_b27ad4300a79_2 e :=
  conclusion_iff check_b27ad4300a79_2 e
example : tests check_b27ad4300a79_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第四十四条（节选）　本省行政区域内经国务院批准设立的海关特殊监管区，可以参照本条例执行。
可选参照与事项核对
-/
def check_6acfc96cd556_44 : Rule :=
  ⟨some "本省行政区域内", "经国务院批准设立的海关特殊监管区", .optional, "本条例执行", false⟩
theorem rule_6acfc96cd556_44 (e : Evidence) :
    review check_6acfc96cd556_44 e = expected check_6acfc96cd556_44 ↔ applies check_6acfc96cd556_44 e :=
  conclusion_iff check_6acfc96cd556_44 e
example : tests check_6acfc96cd556_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第三十一条（节选）　店堂牌匾、门楣不适用本条例。
排除适用与事项核对
-/
def check_c1007b3c4dc5_31 : Rule :=
  ⟨none, "店堂牌匾、门楣", .exclude, "本条例", false⟩
theorem rule_c1007b3c4dc5_31 (e : Evidence) :
    review check_c1007b3c4dc5_31 e = expected check_c1007b3c4dc5_31 ↔ applies check_c1007b3c4dc5_31 e :=
  conclusion_iff check_c1007b3c4dc5_31 e
example : tests check_c1007b3c4dc5_31 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第二条（节选）　本省政府非税收入的立项、执收、资金、票据管理及监督检查，适用本条例。
直接适用与事项核对
-/
def check_1034aad14dff_2 : Rule :=
  ⟨none, "本省政府非税收入的立项、执收、资金、票据管理及监督检查", .direct, "本条例", false⟩
theorem rule_1034aad14dff_2 (e : Evidence) :
    review check_1034aad14dff_2 e = expected check_1034aad14dff_2 ↔ applies check_1034aad14dff_2 e :=
  conclusion_iff check_1034aad14dff_2 e
example : tests check_1034aad14dff_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第二条（节选）　在本省行政区域内开展旅游活动，旅游者合法权益的保护适用本条例。
直接适用与事项核对
-/
def check_eaf6eb99cbef_2 : Rule :=
  ⟨some "在本省行政区域内", "开展旅游活动，旅游者合法权益的保护", .direct, "本条例", false⟩
theorem rule_eaf6eb99cbef_2 (e : Evidence) :
    review check_eaf6eb99cbef_2 e = expected check_eaf6eb99cbef_2 ↔ applies check_eaf6eb99cbef_2 e :=
  conclusion_iff check_eaf6eb99cbef_2 e
example : tests check_eaf6eb99cbef_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第二条（节选）　自产自用林产品不适用本条例。
排除适用与事项核对
-/
def check_cf7acbb8e847_2 : Rule :=
  ⟨none, "自产自用林产品", .exclude, "本条例", false⟩
theorem rule_cf7acbb8e847_2 (e : Evidence) :
    review check_cf7acbb8e847_2 e = expected check_cf7acbb8e847_2 ↔ applies check_cf7acbb8e847_2 e :=
  conclusion_iff check_cf7acbb8e847_2 e
example : tests check_cf7acbb8e847_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第五条（节选）　依法征收、征用或者占用林地致使林地所有权、使用权发生转移的，不适用本条例。
排除适用与事项核对
-/
def check_9b197cccc512_5 : Rule :=
  ⟨none, "依法征收、征用或者占用林地致使林地所有权、使用权发生转移的", .exclude, "本条例", false⟩
theorem rule_9b197cccc512_5 (e : Evidence) :
    review check_9b197cccc512_5 e = expected check_9b197cccc512_5 ↔ applies check_9b197cccc512_5 e :=
  conclusion_iff check_9b197cccc512_5 e
example : tests check_9b197cccc512_5 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第二十四条（节选）　涉案无形资产和服务需要进行价格鉴证的，参照本条例执行。
参照执行与事项核对
-/
def check_d005060d1f86_24 : Rule :=
  ⟨none, "涉案无形资产和服务需要进行价格鉴证的", .byReference, "本条例执行", false⟩
theorem rule_d005060d1f86_24 (e : Evidence) :
    review check_d005060d1f86_24 e = expected check_d005060d1f86_24 ↔ applies check_d005060d1f86_24 e :=
  conclusion_iff check_d005060d1f86_24 e
example : tests check_d005060d1f86_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第二条（节选）　本条例适用于我省的城市渡口、乡村渡口、专用渡口。
直接适用与事项核对
-/
def check_d7b5c707d80f_2 : Rule :=
  ⟨none, "我省的城市渡口、乡村渡口、专用渡口", .direct, "本条例", false⟩
theorem rule_d7b5c707d80f_2 (e : Evidence) :
    review check_d7b5c707d80f_2 e = expected check_d7b5c707d80f_2 ↔ applies check_d7b5c707d80f_2 e :=
  conclusion_iff check_d7b5c707d80f_2 e
example : tests check_d7b5c707d80f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第四十九条（节选）　未纳入湖泊保护名录的湖泊的保护，可以参照本条例有关规定执行。
可选参照与事项核对
-/
def check_9fd83f97aa05_49 : Rule :=
  ⟨none, "未纳入湖泊保护名录的湖泊的保护", .optional, "本条例有关规定执行", true⟩
theorem rule_9fd83f97aa05_49 (e : Evidence) :
    review check_9fd83f97aa05_49 e = expected check_9fd83f97aa05_49 ↔ applies check_9fd83f97aa05_49 e :=
  conclusion_iff check_9fd83f97aa05_49 e
example : tests check_9fd83f97aa05_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .unused, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第八十四条（节选）　省人民代表大会及其常务委员会作出具有地方性法规性质的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_797d3d25c0f4_84 : Rule :=
  ⟨none, "省人民代表大会及其常务委员会作出具有地方性法规性质的决定", .direct, "本条例的有关规定", true⟩
theorem rule_797d3d25c0f4_84 (e : Evidence) :
    review check_797d3d25c0f4_84 e = expected check_797d3d25c0f4_84 ↔ applies check_797d3d25c0f4_84 e :=
  conclusion_iff check_797d3d25c0f4_84 e
example : tests check_797d3d25c0f4_84 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第三十六条（节选）　企业、事业单位以及其他组织建立职工大会制度适用本条例。
直接适用与事项核对
-/
def check_e4717c4274ad_36 : Rule :=
  ⟨none, "企业、事业单位以及其他组织建立职工大会制度", .direct, "本条例", false⟩
theorem rule_e4717c4274ad_36 (e : Evidence) :
    review check_e4717c4274ad_36 e = expected check_e4717c4274ad_36 ↔ applies check_e4717c4274ad_36 e :=
  conclusion_iff check_e4717c4274ad_36 e
example : tests check_e4717c4274ad_36 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第八条（节选）　本条例适用于实行股份合作制改组的城镇和乡村集体企业、合作企业和新组建的股份合作企业。
直接适用与事项核对
-/
def check_05dc7d1961b0_8 : Rule :=
  ⟨none, "实行股份合作制改组的城镇和乡村集体企业、合作企业和新组建的股份合作企业", .direct, "本条例", false⟩
theorem rule_05dc7d1961b0_8 (e : Evidence) :
    review check_05dc7d1961b0_8 e = expected check_05dc7d1961b0_8 ↔ applies check_05dc7d1961b0_8 e :=
  conclusion_iff check_05dc7d1961b0_8 e
example : tests check_05dc7d1961b0_8 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第五十四条（节选）　股份合作制的服务性企业或者其他特殊行业的企业，可参照本条例执行。
可选参照与事项核对
-/
def check_05dc7d1961b0_54 : Rule :=
  ⟨none, "股份合作制的服务性企业或者其他特殊行业的企业", .optional, "本条例执行", false⟩
theorem rule_05dc7d1961b0_54 (e : Evidence) :
    review check_05dc7d1961b0_54 e = expected check_05dc7d1961b0_54 ↔ applies check_05dc7d1961b0_54 e :=
  conclusion_iff check_05dc7d1961b0_54 e
example : tests check_05dc7d1961b0_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第三十八条（节选）　社会组织签订集体合同的，参照本条例执行。
参照执行与事项核对
-/
def check_a9f5c93d8fb4_38 : Rule :=
  ⟨none, "社会组织签订集体合同的", .byReference, "本条例执行", false⟩
theorem rule_a9f5c93d8fb4_38 (e : Evidence) :
    review check_a9f5c93d8fb4_38 e = expected check_a9f5c93d8fb4_38 ↔ applies check_a9f5c93d8fb4_38 e :=
  conclusion_iff check_a9f5c93d8fb4_38 e
example : tests check_a9f5c93d8fb4_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第五十八条（节选）　乡、民族乡、镇人民代表大会开展预算审查监督，参照本条例执行。
参照执行与事项核对
-/
def check_3bed69c150c6_58 : Rule :=
  ⟨none, "乡、民族乡、镇人民代表大会开展预算审查监督", .byReference, "本条例执行", false⟩
theorem rule_3bed69c150c6_58 (e : Evidence) :
    review check_3bed69c150c6_58 e = expected check_3bed69c150c6_58 ↔ applies check_3bed69c150c6_58 e :=
  conclusion_iff check_3bed69c150c6_58 e
example : tests check_3bed69c150c6_58 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第二条（节选）　龙虎山和龟峰风景名胜区的规划、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_f49e4e0b1b01_2 : Rule :=
  ⟨none, "龙虎山和龟峰风景名胜区的规划、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_f49e4e0b1b01_2 (e : Evidence) :
    review check_f49e4e0b1b01_2 e = expected check_f49e4e0b1b01_2 ↔ applies check_f49e4e0b1b01_2 e :=
  conclusion_iff check_f49e4e0b1b01_2 e
example : tests check_f49e4e0b1b01_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
