import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第五十二条（节选）　违反本条例第三十一条规定，所作决议、决定或者制定的村规民约、村民自治章程、农牧民专业合作社及其他股份制合作组织章程有歧视、侵害妇女财产权益内容的，由苏木乡镇人民政府责令改正，
责令改正事项核对
-/
def check_a0e9d924ed5c_52 : Rule :=
  ⟨"违反本条例第三十一条规定，所作决议、决定或者制定的村规民约、村民自治章程、农牧民专业合作社及其他股份制合作组织章程有歧视、侵害妇女财产权益内容的", "苏木乡镇人民政府", "改正", .unspecified⟩
theorem rule_a0e9d924ed5c_52 (e : Evidence) :
    review check_a0e9d924ed5c_52 e = .matched ↔ confirmed check_a0e9d924ed5c_52 e :=
  matched_iff check_a0e9d924ed5c_52 e
example : tests check_a0e9d924ed5c_52 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第五十四条（节选）　违反本条例第二十八条规定，制作、复制、出版、发布、传播危害未成年人身心健康内容的图书、报刊、电影、广播电视节目、舞台艺术作品、音像制品、电子出版物和网络信息的，由相关部门按照职责分工责令改正，
责令改正事项核对
-/
def check_99d6c6655cee_54 : Rule :=
  ⟨"违反本条例第二十八条规定，制作、复制、出版、发布、传播危害未成年人身心健康内容的图书、报刊、电影、广播电视节目、舞台艺术作品、音像制品、电子出版物和网络信息的", "相关部门按照职责分工", "改正", .unspecified⟩
theorem rule_99d6c6655cee_54 (e : Evidence) :
    review check_99d6c6655cee_54 e = .matched ↔ confirmed check_99d6c6655cee_54 e :=
  matched_iff check_99d6c6655cee_54 e
example : tests check_99d6c6655cee_54 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
