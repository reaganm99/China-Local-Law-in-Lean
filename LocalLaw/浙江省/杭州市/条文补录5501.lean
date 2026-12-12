import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第十条（节选）　符合法律、行政法规规定的公共利益需要，确需征收房屋的，由政府依法确定的建设活动组织实施单位向房屋征收部门提出拟征收房屋范围、说明符合公共利益需要的具体情形，并提交征收补偿初步方案。
依法办理主体核对
-/
def check_054605e2efb7_10 : Rule := ⟨"符合法律、行政法规规定的公共利益需要，确需征收房屋的，", "政府", .assigned, "确定的建设活动组织实施单位向房屋征收部门提出拟征收房屋范围、说明符合公共利益需要的具体情形，并提交征收补偿初步方案"⟩
theorem rule_054605e2efb7_10 (e : Evidence) :
    review check_054605e2efb7_10 e = .confirmed ↔ verified check_054605e2efb7_10 e :=
  verified_iff check_054605e2efb7_10 e
example : tests check_054605e2efb7_10 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第二十五条（节选）　被征收房屋的价值，由房地产价格评估机构依法评估确定；
依法办理主体核对
-/
def check_054605e2efb7_25 : Rule := ⟨"被征收房屋的价值，", "房地产价格评估机构", .assigned, "评估确定"⟩
theorem rule_054605e2efb7_25 (e : Evidence) :
    review check_054605e2efb7_25 e = .confirmed ↔ verified check_054605e2efb7_25 e :=
  verified_iff check_054605e2efb7_25 e
example : tests check_054605e2efb7_25 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第三十八条（节选）　因搬迁造成生产设备无法恢复使用的，重置费由资产评估机构依法评估确定。
依法办理主体核对
-/
def check_054605e2efb7_38 : Rule := ⟨"因搬迁造成生产设备无法恢复使用的，重置费", "资产评估机构", .assigned, "评估确定"⟩
theorem rule_054605e2efb7_38 (e : Evidence) :
    review check_054605e2efb7_38 e = .confirmed ↔ verified check_054605e2efb7_38 e :=
  verified_iff check_054605e2efb7_38 e
example : tests check_054605e2efb7_38 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第二十八条（节选）　因生态保护等公共利益需要，造成湿地所有者或者使用者合法权益受到损害的，市或者区、县（市）人民政府应当依法给予补偿，具体补偿办法由市人民政府另行制定。
依法履行事项核对
-/
def check_c2bb5514f5c1_28 : Rule := ⟨"因生态保护等公共利益需要，造成湿地所有者或者使用者合法权益受到损害的，", "市或者区、县（市）人民政府", .duty, "给予补偿，具体补偿办法由市人民政府另行制定"⟩
theorem rule_c2bb5514f5c1_28 (e : Evidence) :
    review check_c2bb5514f5c1_28 e = .confirmed ↔ verified check_c2bb5514f5c1_28 e :=
  verified_iff check_c2bb5514f5c1_28 e
example : tests check_c2bb5514f5c1_28 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第三十四条（节选）　未取得杭州老字号认定或者已被撤销杭州老字号认定，伪造、冒用市商务主管部门发布的杭州老字号标识或者颁发的杭州老字号证书、牌匾，违反《中华人民共和国反不正当竞争法》《中华人民共和国广告法》等法律、法规的，由市和区、县（市）市场监督管理部门依法进行查处。
依法办理主体核对
-/
def check_c161619ed6b6_34 : Rule := ⟨"未取得杭州老字号认定或者已被撤销杭州老字号认定，伪造、冒用市商务主管部门发布的杭州老字号标识或者颁发的杭州老字号证书、牌匾，违反《中华人民共和国反不正当竞争法》《中华人民共和国广告法》等法律、法规的，", "市和区、县（市）市场监督管理部门", .assigned, "进行查处"⟩
theorem rule_c161619ed6b6_34 (e : Evidence) :
    review check_c161619ed6b6_34 e = .confirmed ↔ verified check_c161619ed6b6_34 e :=
  verified_iff check_c161619ed6b6_34 e
example : tests check_c161619ed6b6_34 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
