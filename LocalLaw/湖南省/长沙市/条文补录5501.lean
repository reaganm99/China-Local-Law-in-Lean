import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第十六条（节选）　本行政区域内保存文物特别丰富并且具有重大历史价值或者革命纪念意义的城镇、街道、村庄，市人民政府应当依法将其申报为历史文化街区、村镇。
依法履行事项核对
-/
def check_8cd18d6a2722_16 : Rule := ⟨"本行政区域内保存文物特别丰富并且具有重大历史价值或者革命纪念意义的城镇、街道、村庄，", "市人民政府", .duty, "将其申报为历史文化街区、村镇"⟩
theorem rule_8cd18d6a2722_16 (e : Evidence) :
    review check_8cd18d6a2722_16 e = .confirmed ↔ verified check_8cd18d6a2722_16 e :=
  verified_iff check_8cd18d6a2722_16 e
example : tests check_8cd18d6a2722_16 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第三十九条（节选）　自然资源和规划、住房和城乡建设等行政主管部门应当依法对居家养老服务设施规划布局、规划设计、施工建设、验收等实施监督管理。
依法履行事项核对
-/
def check_74641ee329ee_39 : Rule := ⟨"", "自然资源和规划、住房和城乡建设等行政主管部门", .duty, "对居家养老服务设施规划布局、规划设计、施工建设、验收等实施监督管理"⟩
theorem rule_74641ee329ee_39 (e : Evidence) :
    review check_74641ee329ee_39 e = .confirmed ↔ verified check_74641ee329ee_39 e :=
  verified_iff check_74641ee329ee_39 e
example : tests check_74641ee329ee_39 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第四十五条（节选）　市、区县（市）民政行政主管部门应当依法对严重违法失信的居家养老服务组织和从业人员实行信用约束、联合惩戒等措施。
依法履行事项核对
-/
def check_74641ee329ee_45 : Rule := ⟨"", "市、区县（市）民政行政主管部门", .duty, "对严重违法失信的居家养老服务组织和从业人员实行信用约束、联合惩戒等措施"⟩
theorem rule_74641ee329ee_45 (e : Evidence) :
    review check_74641ee329ee_45 e = .confirmed ↔ verified check_74641ee329ee_45 e :=
  verified_iff check_74641ee329ee_45 e
example : tests check_74641ee329ee_45 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第十二条（节选）　为了帮助特定对象，自然人、法人或者其他组织可以依法面向本单位、本社区（村）等特定人群开展慈善募捐活动和民间互助性的捐赠活动。
依法许可事项核对
-/
def check_34afc8529bbb_12 : Rule := ⟨"为了帮助特定对象，", "自然人、法人或者其他组织", .permission, "面向本单位、本社区（村）等特定人群开展慈善募捐活动和民间互助性的捐赠活动"⟩
theorem rule_34afc8529bbb_12 (e : Evidence) :
    review check_34afc8529bbb_12 e = .confirmed ↔ verified check_34afc8529bbb_12 e :=
  verified_iff check_34afc8529bbb_12 e
example : tests check_34afc8529bbb_12 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第十四条（节选）　在行政执法监督工作中，发现行政执法人员有违法行为的，交由有关机关依法处理。
依法办理主体核对
-/
def check_ad31adc68c0c_14 : Rule := ⟨"在行政执法监督工作中，发现行政执法人员有违法行为的，交", "有关机关", .assigned, "处理"⟩
theorem rule_ad31adc68c0c_14 (e : Evidence) :
    review check_ad31adc68c0c_14 e = .confirmed ↔ verified check_ad31adc68c0c_14 e :=
  verified_iff check_ad31adc68c0c_14 e
example : tests check_ad31adc68c0c_14 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
