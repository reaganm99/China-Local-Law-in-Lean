import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_a0ee6a018fa7_41 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_a0ee6a018fa7_41 (e : Evidence) :
    review check_a0ee6a018fa7_41 e = branch check_a0ee6a018fa7_41 ↔ matched check_a0ee6a018fa7_41 e :=
  branch_iff check_a0ee6a018fa7_41 e
example : tests check_a0ee6a018fa7_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第四十二条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_331d1c6e4aec_42 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_331d1c6e4aec_42 (e : Evidence) :
    review check_331d1c6e4aec_42 e = branch check_331d1c6e4aec_42 ↔ matched check_331d1c6e4aec_42 e :=
  branch_iff check_331d1c6e4aec_42 e
example : tests check_331d1c6e4aec_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第四十一条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_bd3a2edd12a5_41 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_bd3a2edd12a5_41 (e : Evidence) :
    review check_bd3a2edd12a5_41 e = branch check_bd3a2edd12a5_41 ↔ matched check_bd3a2edd12a5_41 e :=
  branch_iff check_bd3a2edd12a5_41 e
example : tests check_bd3a2edd12a5_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第三十四条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_7b82deb6ddfb_34 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_7b82deb6ddfb_34 (e : Evidence) :
    review check_7b82deb6ddfb_34 e = branch check_7b82deb6ddfb_34 ↔ matched check_7b82deb6ddfb_34 e :=
  branch_iff check_7b82deb6ddfb_34 e
example : tests check_7b82deb6ddfb_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_dd769864939c_47 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_dd769864939c_47 (e : Evidence) :
    review check_dd769864939c_47 e = branch check_dd769864939c_47 ↔ matched check_dd769864939c_47 e :=
  branch_iff check_dd769864939c_47 e
example : tests check_dd769864939c_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第二十七条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_a9636c9b0856_27 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_a9636c9b0856_27 (e : Evidence) :
    review check_a9636c9b0856_27 e = branch check_a9636c9b0856_27 ↔ matched check_a9636c9b0856_27 e :=
  branch_iff check_a9636c9b0856_27 e
example : tests check_a9636c9b0856_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第四十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_0d34ae0a35ec_43 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_0d34ae0a35ec_43 (e : Evidence) :
    review check_0d34ae0a35ec_43 e = branch check_0d34ae0a35ec_43 ↔ matched check_0d34ae0a35ec_43 e :=
  branch_iff check_0d34ae0a35ec_43 e
example : tests check_0d34ae0a35ec_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
