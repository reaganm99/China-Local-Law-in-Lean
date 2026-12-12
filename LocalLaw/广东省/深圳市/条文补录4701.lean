import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第二十三条（节选）　市人民政府应当在换届或者机构调整时提前向市人大常委会报告拟提请决定任免人员的部门名单。
层级履行核对
-/
def check_35651e14deb9_23 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "在换届或者机构调整时提前向市人大常委会报告拟提请决定任免人员的部门名单"⟩
theorem rule_35651e14deb9_23 (e : Evidence) :
    review check_35651e14deb9_23 e = .differentLevel ↔
    (e check_35651e14deb9_23).area = .yes ∧ ∃ k, (e check_35651e14deb9_23).category = some k ∧
      k ∉ check_35651e14deb9_23.named := other_level_iff check_35651e14deb9_23 e
example : tests check_35651e14deb9_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第九条（节选）　市、区人民政府应当对在安全管理工作中做出显著成绩的单位和个人给予表彰和奖励；
层级履行核对
-/
def check_622b7411ad0a_9 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对在安全管理工作中做出显著成绩的单位和个人给予表彰和奖励"⟩
theorem rule_622b7411ad0a_9 (e : Evidence) :
    review check_622b7411ad0a_9 e = .differentLevel ↔
    (e check_622b7411ad0a_9).area = .yes ∧ ∃ k, (e check_622b7411ad0a_9).category = some k ∧
      k ∉ check_622b7411ad0a_9.named := other_level_iff check_622b7411ad0a_9 e
example : tests check_622b7411ad0a_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第五十六条（节选）　市、区人民政府应当建立生活垃圾分类激励机制，完善考核评估制度，对成绩突出的单位、家庭或者个人按照有关规定给予表彰或者奖励。
层级履行核对
-/
def check_c9757f2a337c_56 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "建立生活垃圾分类激励机制，完善考核评估制度，对成绩突出的单位、家庭或者个人按照有关规定给予表彰或者奖励"⟩
theorem rule_c9757f2a337c_56 (e : Evidence) :
    review check_c9757f2a337c_56 e = .differentLevel ↔
    (e check_c9757f2a337c_56).area = .yes ∧ ∃ k, (e check_c9757f2a337c_56).category = some k ∧
      k ∉ check_c9757f2a337c_56.named := other_level_iff check_c9757f2a337c_56 e
example : tests check_c9757f2a337c_56 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
