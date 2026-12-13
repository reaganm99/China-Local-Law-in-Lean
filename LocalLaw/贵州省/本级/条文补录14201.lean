import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第四十四条（节选）　国土资源行政主管部门、有关部门及其工作人员，在地质环境保护监督管理工作中，违反本条例规定，有下列情形之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：（一）不履行地质环境保护监督管理职责，发现破坏地质环境的违法行为不予查处，或者不依法组织专家进行评估或者评审的；（二）侵占、挪用地质灾害防治专项资金或者矿山地质环境治理恢复保证金的；（三）不按规定公布地质环境状况公报的；（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举情形择一核对
-/
def check_fcf593e694bf_44 : Rule := ⟨"国土资源行政主管部门、有关部门及其工作人员，在地质环境保护监督管理工作中，违反本条例规定，有", "下列情形之一，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予行政处分",
    "不履行地质环境保护监督管理职责，发现破坏地质环境的违法行为不予查处，或者不依法组织专家进行评估或者评审的", "侵占、挪用地质灾害防治专项资金或者矿山地质环境治理恢复保证金的", ["不按规定公布地质环境状况公报的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"], some "有其他玩忽职守、滥用职权、徇私舞弊行为的"⟩
theorem rule_fcf593e694bf_44 (e : Evidence) :
    review check_fcf593e694bf_44 e = .triggered ↔ hit check_fcf593e694bf_44 e :=
  hit_iff check_fcf593e694bf_44 e
example : tests check_fcf593e694bf_44 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第三十六条（节选）　行政机关工作人员有下列行为之一，尚不构成犯罪的，依法给予行政处分：（一）未按照规定条件、标准或者程序认定高新技术产业发展项目或者高新技术企业资格的；（二）滥用职权审批扶持资金或者其他专项资金的；（三）利用职权徇私舞弊，牟取非法利益的；（四）其他违法行使职权的行为。
列举行为择一核对
-/
def check_bb0aaecca007_36 : Rule := ⟨"行政机关工作人员有", "下列行为之一，尚不构成犯罪的，依法给予行政处分",
    "未按照规定条件、标准或者程序认定高新技术产业发展项目或者高新技术企业资格的", "滥用职权审批扶持资金或者其他专项资金的", ["利用职权徇私舞弊，牟取非法利益的", "其他违法行使职权的行为"], some "其他违法行使职权的行为"⟩
theorem rule_bb0aaecca007_36 (e : Evidence) :
    review check_bb0aaecca007_36 e = .triggered ↔ hit check_bb0aaecca007_36 e :=
  hit_iff check_bb0aaecca007_36 e
example : tests check_bb0aaecca007_36 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
