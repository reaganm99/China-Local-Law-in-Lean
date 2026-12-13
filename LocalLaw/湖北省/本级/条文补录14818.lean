import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第四十一条（节选）　县级以上人民政府应当建立完善体育行政执法工作机制，
制度建立和完善分项核对
-/
def check_6b7b02789fb2_41 : Rule :=
  ⟨"县级以上人民政府", .duty, "", .establish, (some .improve), "体育行政执法工作机制"⟩
theorem rule_6b7b02789fb2_41 (e : Evidence) :
    review check_6b7b02789fb2_41 e = .matched ↔ confirmed check_6b7b02789fb2_41 e :=
  matched_iff check_6b7b02789fb2_41 e
example : tests check_6b7b02789fb2_41 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .matched, .missing, .matched, .matched, .matched] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第十九条（节选）　残疾鉴定实行免费制度。
制度运行与推行核对
-/
def check_b335d74bc9ca_19 : Rule :=
  ⟨"残疾鉴定", .stated, "", .operate, none, "免费制度"⟩
theorem rule_b335d74bc9ca_19 (e : Evidence) :
    review check_b335d74bc9ca_19 e = .matched ↔ confirmed check_b335d74bc9ca_19 e :=
  matched_iff check_b335d74bc9ca_19 e
example : tests check_b335d74bc9ca_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第二十四条（节选）　鉴定实行回避制度。
制度运行与推行核对
-/
def check_55aa4e3a1c75_24 : Rule :=
  ⟨"鉴定", .stated, "", .operate, none, "回避制度"⟩
theorem rule_55aa4e3a1c75_24 (e : Evidence) :
    review check_55aa4e3a1c75_24 e = .matched ↔ confirmed check_55aa4e3a1c75_24 e :=
  matched_iff check_55aa4e3a1c75_24 e
example : tests check_55aa4e3a1c75_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
