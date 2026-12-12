import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第十条（节选）　市、县（区）人民政府应当组织林业草原、自然资源、农业农村等相关部门，定期对那曲冬虫夏草的产量、生长和分布情况等进行普查，建立资源档案，并向社会公布。
并列公开核对
-/
def check_5972f075a288_10 : Rule := ⟨"市、县（区）人民政府", "组织林业草原、自然资源、农业农村等相关部门，定期对那曲冬虫夏草的产量、生长和分布情况等进行普查，建立资源档案", .audience "向社会", "公布"⟩
theorem rule_5972f075a288_10 (e : Evidence) :
    review check_5972f075a288_10 e = .met ↔ fulfilled check_5972f075a288_10 e :=
  met_iff check_5972f075a288_10 e
example : tests check_5972f075a288_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第十条（节选）　保护区的划定，应当充分考虑高寒生态系统脆弱性和水源涵养功能，结合水源地理位置、水源类型、水文、气象、地质特征、环境状况等因素，并符合国家相关技术规范要求。
并列行为核对
-/
def check_fad54f77c27e_10 : Rule := ⟨"保护区的划定，", "充分考虑高寒生态系统脆弱性和水源涵养功能，结合水源地理位置、水源类型、水文、气象、地质特征、环境状况等因素", .none, "符合国家相关技术规范要求"⟩
theorem rule_fad54f77c27e_10 (e : Evidence) :
    review check_fad54f77c27e_10 e = .met ↔ fulfilled check_fad54f77c27e_10 e :=
  met_iff check_fad54f77c27e_10 e
example : tests check_fad54f77c27e_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
