import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第十八条（节选）　榆林市、神木市人民政府要建立红碱淖保护区长效补水机制，开展省际区域协作，采取科学利用雨洪水、充分利用再生水、生态补水、生态调水等方式，保障红碱淖保护区水质、水量需求，
列明手段与对应事项核对
-/
def check_78dccac06942_18 : Rule :=
  ⟨"榆林市、神木市人民政府要建立红碱淖保护区长效补水机制，开展省际区域协作，采取", ["科学利用雨洪水", "充分利用再生水", "生态补水", "生态调水"], "方式", "保障红碱淖保护区水质、水量需求"⟩
theorem rule_78dccac06942_18 (e : Evidence) :
    review check_78dccac06942_18 e = .listed ↔ matched check_78dccac06942_18 e :=
  listed_iff check_78dccac06942_18 e
example : tests check_78dccac06942_18 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第三十一条（节选）　市、靖边县文物行政部门和统万城遗址保护管理机构应当将统万城遗址文化保护传承标志、标识和艺术表现方法等，以申请专利、注册商标、登记版权等方式加以保护。
列明手段与对应事项核对
-/
def check_e57a31b82af3_31 : Rule :=
  ⟨"市、靖边县文物行政部门和统万城遗址保护管理机构应当将统万城遗址文化保护传承标志、标识和艺术表现方法等，以", ["申请专利", "注册商标", "登记版权"], "方式", "加以保护"⟩
theorem rule_e57a31b82af3_31 (e : Evidence) :
    review check_e57a31b82af3_31 e = .listed ↔ matched check_e57a31b82af3_31 e :=
  listed_iff check_e57a31b82af3_31 e
example : tests check_e57a31b82af3_31 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
