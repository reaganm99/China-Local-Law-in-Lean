import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第七条（节选）　本市实行吴文化地名保护名录制度。
制度运行与推行核对
-/
def check_6990b51241d3_7 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "吴文化地名保护名录制度"⟩
theorem rule_6990b51241d3_7 (e : Evidence) :
    review check_6990b51241d3_7 e = .matched ↔ confirmed check_6990b51241d3_7 e :=
  matched_iff check_6990b51241d3_7 e
example : tests check_6990b51241d3_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第十一条（节选）　本市市容环卫管理工作实行责任区制度。
制度运行与推行核对
-/
def check_de15729894bf_11 : Rule :=
  ⟨"本市市容环卫管理工作", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_de15729894bf_11 (e : Evidence) :
    review check_de15729894bf_11 e = .matched ↔ confirmed check_de15729894bf_11 e :=
  matched_iff check_de15729894bf_11 e
example : tests check_de15729894bf_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第五十三条（节选）　本市实行数据安全责任制，
制度运行与推行核对
-/
def check_d4fabcc0b2f3_53 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "数据安全责任制"⟩
theorem rule_d4fabcc0b2f3_53 (e : Evidence) :
    review check_d4fabcc0b2f3_53 e = .matched ↔ confirmed check_d4fabcc0b2f3_53 e :=
  matched_iff check_d4fabcc0b2f3_53 e
example : tests check_d4fabcc0b2f3_53 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第十条（节选）　档案行政管理部门对立档单位的档案工作实行年度评价制度。
制度运行与推行核对
-/
def check_3bcc3d766935_10 : Rule :=
  ⟨"档案行政管理部门对立档单位的档案工作", .stated, "", .operate, none, "年度评价制度"⟩
theorem rule_3bcc3d766935_10 (e : Evidence) :
    review check_3bcc3d766935_10 e = .matched ↔ confirmed check_3bcc3d766935_10 e :=
  matched_iff check_3bcc3d766935_10 e
example : tests check_3bcc3d766935_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第十五条（节选）　湿地依法实行分级管理、名录管理。
制度运行与推行核对
-/
def check_e1a12cb1528a_15 : Rule :=
  ⟨"湿地", .stated, "依法", .operate, none, "分级管理、名录管理"⟩
theorem rule_e1a12cb1528a_15 (e : Evidence) :
    review check_e1a12cb1528a_15 e = .matched ↔ confirmed check_e1a12cb1528a_15 e :=
  matched_iff check_e1a12cb1528a_15 e
example : tests check_e1a12cb1528a_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第三十八条（节选）　本市实行科技人才分类评价机制，
制度运行与推行核对
-/
def check_89dce6e46fe9_38 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "科技人才分类评价机制"⟩
theorem rule_89dce6e46fe9_38 (e : Evidence) :
    review check_89dce6e46fe9_38 e = .matched ↔ confirmed check_89dce6e46fe9_38 e :=
  matched_iff check_89dce6e46fe9_38 e
example : tests check_89dce6e46fe9_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
