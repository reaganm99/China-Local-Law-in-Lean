import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_452a65d7b3fd_34 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_452a65d7b3fd_34 (e : Evidence) :
    review check_452a65d7b3fd_34 e = branch check_452a65d7b3fd_34 ↔ matched check_452a65d7b3fd_34 e :=
  branch_iff check_452a65d7b3fd_34 e
example : tests check_452a65d7b3fd_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《兰州市全民义务植树办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d11426b170f60
原文节选
第十九条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_dfee331216e8_19 : Rule :=
  ⟨"违反本办法规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_dfee331216e8_19 (e : Evidence) :
    review check_dfee331216e8_19 e = branch check_dfee331216e8_19 ↔ matched check_dfee331216e8_19 e :=
  branch_iff check_dfee331216e8_19 e
example : tests check_dfee331216e8_19 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第四十六条（节选）　法律、法规对林地、林木管理已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_c7b9dc5af577_46 : Rule :=
  ⟨"", "法律、法规对林地、林木管理已有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_c7b9dc5af577_46 (e : Evidence) :
    review check_c7b9dc5af577_46 e = branch check_c7b9dc5af577_46 ↔ matched check_c7b9dc5af577_46 e :=
  branch_iff check_c7b9dc5af577_46 e
example : tests check_c7b9dc5af577_46 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第二十三条（节选）　违反本办法规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_56c3efcd5cb8_23 : Rule :=
  ⟨"违反本办法规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_56c3efcd5cb8_23 (e : Evidence) :
    review check_56c3efcd5cb8_23 e = branch check_56c3efcd5cb8_23 ↔ matched check_56c3efcd5cb8_23 e :=
  branch_iff check_56c3efcd5cb8_23 e
example : tests check_56c3efcd5cb8_23 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第三十条（节选）　双方另有约定的除外。
另有约定例外核对
-/
def check_b5f79c8eeb78_30 : Rule :=
  ⟨"", "双方另有约定", "的除外", .agreement, [], false⟩
theorem rule_b5f79c8eeb78_30 (e : Evidence) :
    review check_b5f79c8eeb78_30 e = branch check_b5f79c8eeb78_30 ↔ matched check_b5f79c8eeb78_30 e :=
  branch_iff check_b5f79c8eeb78_30 e
example : tests check_b5f79c8eeb78_30 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_b5f79c8eeb78_52 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_b5f79c8eeb78_52 (e : Evidence) :
    review check_b5f79c8eeb78_52 e = branch check_b5f79c8eeb78_52 ↔ matched check_b5f79c8eeb78_52 e :=
  branch_iff check_b5f79c8eeb78_52 e
example : tests check_b5f79c8eeb78_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_2d08586e9de8_50 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_2d08586e9de8_50 (e : Evidence) :
    review check_2d08586e9de8_50 e = branch check_2d08586e9de8_50 ↔ matched check_2d08586e9de8_50 e :=
  branch_iff check_2d08586e9de8_50 e
example : tests check_2d08586e9de8_50 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，依照其规定执行。
另有规定援引核对
-/
def check_f772148ff8c2_39 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有法律责任规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_f772148ff8c2_39 (e : Evidence) :
    review check_f772148ff8c2_39 e = branch check_f772148ff8c2_39 ↔ matched check_f772148ff8c2_39 e :=
  branch_iff check_f772148ff8c2_39 e
example : tests check_f772148ff8c2_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第三十七条（节选）　违反本条例规定的行为,法律、行政法规已有处罚规定的,从其规定。
另有规定援引核对
-/
def check_5e104a6dae02_37 : Rule :=
  ⟨"违反本条例规定的行为,", "法律、行政法规已有处罚规定", "的,从其规定", .law, [.administrative], true⟩
theorem rule_5e104a6dae02_37 (e : Evidence) :
    review check_5e104a6dae02_37 e = branch check_5e104a6dae02_37 ↔ matched check_5e104a6dae02_37 e :=
  branch_iff check_5e104a6dae02_37 e
example : tests check_5e104a6dae02_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_4f5ac9f18c67_29 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_4f5ac9f18c67_29 (e : Evidence) :
    review check_4f5ac9f18c67_29 e = branch check_4f5ac9f18c67_29 ↔ matched check_4f5ac9f18c67_29 e :=
  branch_iff check_4f5ac9f18c67_29 e
example : tests check_4f5ac9f18c67_29 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第二十五条（节选）　保护区的具体范围应当向社会公布，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_2472ad7ec116_25 : Rule :=
  ⟨"保护区的具体范围应当向社会公布，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_2472ad7ec116_25 (e : Evidence) :
    review check_2472ad7ec116_25 e = branch check_2472ad7ec116_25 ↔ matched check_2472ad7ec116_25 e :=
  branch_iff check_2472ad7ec116_25 e
example : tests check_2472ad7ec116_25 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第二条（节选）　法律、法规对大景区保护管理及其有关活动已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_02bf2fd9aeaf_2 : Rule :=
  ⟨"", "法律、法规对大景区保护管理及其有关活动已有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_02bf2fd9aeaf_2 (e : Evidence) :
    review check_02bf2fd9aeaf_2 e = branch check_02bf2fd9aeaf_2 ↔ matched check_02bf2fd9aeaf_2 e :=
  branch_iff check_02bf2fd9aeaf_2 e
example : tests check_02bf2fd9aeaf_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，依照其规定执行。
另有规定援引核对
-/
def check_02bf2fd9aeaf_52 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有法律责任规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_02bf2fd9aeaf_52 (e : Evidence) :
    review check_02bf2fd9aeaf_52 e = branch check_02bf2fd9aeaf_52 ↔ matched check_02bf2fd9aeaf_52 e :=
  branch_iff check_02bf2fd9aeaf_52 e
example : tests check_02bf2fd9aeaf_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第二十五条（节选）　法律、法规对保护区管理已经有规定的，依照其规定执行。
另有规定援引核对
-/
def check_0f0b676b9184_25 : Rule :=
  ⟨"", "法律、法规对保护区管理已经有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_0f0b676b9184_25 (e : Evidence) :
    review check_0f0b676b9184_25 e = branch check_0f0b676b9184_25 ↔ matched check_0f0b676b9184_25 e :=
  branch_iff check_0f0b676b9184_25 e
example : tests check_0f0b676b9184_25 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
