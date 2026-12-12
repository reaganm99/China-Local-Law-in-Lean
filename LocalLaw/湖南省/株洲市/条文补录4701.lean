import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第十四条（节选）　市、县（市、区）人民政府应当推行垃圾分类投放和处理制度，建设完善的垃圾收集处理设施，统筹垃圾处理及循环利用。
层级履行核对
-/
def check_28ac0bec9152_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "推行垃圾分类投放和处理制度，建设完善的垃圾收集处理设施，统筹垃圾处理及循环利用"⟩
theorem rule_28ac0bec9152_14 (e : Evidence) :
    review check_28ac0bec9152_14 e = .differentLevel ↔
    (e check_28ac0bec9152_14).area = .yes ∧ ∃ k, (e check_28ac0bec9152_14).category = some k ∧
      k ∉ check_28ac0bec9152_14.named := other_level_iff check_28ac0bec9152_14 e
example : tests check_28ac0bec9152_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《株洲市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997
原文节选
第九条（节选）　市人民政府有关部门应当会同萍乡市人民政府有关部门加强道路扬尘协同监管，对在两市交界处车辆未按照规定密闭运输、随意倾倒和抛撒建筑垃圾等行为开展联合整治。
层级履行核对
-/
def check_df2181ab4a52_9 : Rule :=
  ⟨"市人民政府", [.city], (some "有关部门"), false, .duty, "会同萍乡市人民政府有关部门加强道路扬尘协同监管，对在两市交界处车辆未按照规定密闭运输、随意倾倒和抛撒建筑垃圾等行为开展联合整治"⟩
theorem rule_df2181ab4a52_9 (e : Evidence) :
    review check_df2181ab4a52_9 e = .differentLevel ↔
    (e check_df2181ab4a52_9).area = .yes ∧ ∃ k, (e check_df2181ab4a52_9).category = some k ∧
      k ∉ check_df2181ab4a52_9.named := other_level_iff check_df2181ab4a52_9 e
example : tests check_df2181ab4a52_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第三十条（节选）　市、县（市、区）人民政府应当综合运用行政、经济、法律等手段，制定财政、融资、文化、土地和职工安置等政策，对工业遗产进行综合开发利用。
层级履行核对
-/
def check_3914d4ff0e53_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "综合运用行政、经济、法律等手段，制定财政、融资、文化、土地和职工安置等政策，对工业遗产进行综合开发利用"⟩
theorem rule_3914d4ff0e53_30 (e : Evidence) :
    review check_3914d4ff0e53_30 e = .differentLevel ↔
    (e check_3914d4ff0e53_30).area = .yes ∧ ∃ k, (e check_3914d4ff0e53_30).category = some k ∧
      k ∉ check_3914d4ff0e53_30.named := other_level_iff check_3914d4ff0e53_30 e
example : tests check_3914d4ff0e53_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
原文节选
第十三条（节选）　市、县（市、区）人民政府及其有关部门应当会同萍乡市同级人民政府及其有关部门依法公开萍水河—渌水流域协同保护相关信息，完善公众参与协同保护程序，为公民、法人和非法人组织参与和监督萍水河—渌水流域协同保护提供便利。
层级履行核对
-/
def check_2f6d0f1aee5e_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "会同萍乡市同级人民政府及其有关部门依法公开萍水河—渌水流域协同保护相关信息，完善公众参与协同保护程序，为公民、法人和非法人组织参与和监督萍水河—渌水流域协同保护提供便利"⟩
theorem rule_2f6d0f1aee5e_13 (e : Evidence) :
    review check_2f6d0f1aee5e_13 e = .differentLevel ↔
    (e check_2f6d0f1aee5e_13).area = .yes ∧ ∃ k, (e check_2f6d0f1aee5e_13).category = some k ∧
      k ∉ check_2f6d0f1aee5e_13.named := other_level_iff check_2f6d0f1aee5e_13 e
example : tests check_2f6d0f1aee5e_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
