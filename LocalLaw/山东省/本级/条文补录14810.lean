import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第十一条（节选）　未成年人的父母或者其他监护人应当对未成年人进行交通出行、健康上网和防欺凌、防诈骗、防拐卖、防性侵等方面的安全知识教育，
对字限定与同案行为核对
-/
def check_bb709dcc5de3_11 : Rule :=
  ⟨"未成年人的父母或者其他监护人", false, .regarding, "未成年人", "进行", "交通出行、健康上网和防欺凌、防诈骗、防拐卖、防性侵等方面的安全知识教育"⟩
theorem rule_bb709dcc5de3_11 (e : Evidence) :
    review check_bb709dcc5de3_11 e = .matched ↔ confirmed check_bb709dcc5de3_11 e :=
  matched_iff check_bb709dcc5de3_11 e
example : tests check_bb709dcc5de3_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第十六条（节选）　确需变更的，港口岸线使用人应当向所在地设区的市人民政府交通港口管理部门提出书面申请，
向字限定与同案行为核对
-/
def check_4d5da570eeed_16 : Rule :=
  ⟨"确需变更的，港口岸线使用人", false, .toward, "所在地设区的市人民政府交通港口管理部门", "提出", "书面申请"⟩
theorem rule_4d5da570eeed_16 (e : Evidence) :
    review check_4d5da570eeed_16 e = .matched ↔ confirmed check_4d5da570eeed_16 e :=
  matched_iff check_4d5da570eeed_16 e
example : tests check_4d5da570eeed_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第九条（节选）　其他有关部门可以对其工作领域内的非物质文化遗产进行调查。
对字限定与同案行为核对
-/
def check_362e5db5185c_9 : Rule :=
  ⟨"其他有关部门", true, .regarding, "其工作领域内的非物质文化遗产", "进行", "调查"⟩
theorem rule_362e5db5185c_9 (e : Evidence) :
    review check_362e5db5185c_9 e = .matched ↔ confirmed check_362e5db5185c_9 e :=
  matched_iff check_362e5db5185c_9 e
example : tests check_362e5db5185c_9 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第四十七条（节选）　专门学校应当对接受专门教育的未成年人分级分类进行教育和矫治，
对字限定与同案行为核对
-/
def check_0384efc776c0_47 : Rule :=
  ⟨"专门学校", false, .regarding, "接受专门教育的未成年人分级分类", "进行", "教育和矫治"⟩
theorem rule_0384efc776c0_47 (e : Evidence) :
    review check_0384efc776c0_47 e = .matched ↔ confirmed check_0384efc776c0_47 e :=
  matched_iff check_0384efc776c0_47 e
example : tests check_0384efc776c0_47 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第五十三条（节选）　人民检察院依法开展附条件不起诉监督考察工作，应当将附条件不起诉的未成年人参加公益活动、学习培训、改正不良习惯、改善人际关系等情况作为监督考察的重要内容。
将字限定与同案行为核对
-/
def check_0384efc776c0_53 : Rule :=
  ⟨"人民检察院依法开展附条件不起诉监督考察工作，", false, .object, "附条件不起诉的未成年人参加公益活动、学习培训、改正不良习惯、改善人际关系等情况", "作为", "监督考察的重要内容"⟩
theorem rule_0384efc776c0_53 (e : Evidence) :
    review check_0384efc776c0_53 e = .matched ↔ confirmed check_0384efc776c0_53 e :=
  matched_iff check_0384efc776c0_53 e
example : tests check_0384efc776c0_53 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
