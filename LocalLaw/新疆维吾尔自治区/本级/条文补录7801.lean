import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第九条（节选）　自治区通信管理机构根据国家信息通信行业发展规划、自治区信息化发展规划，组织编制自治区通信行业发展规划和通信设施建设专项规划，经征求有关部门意见后发布实施，并报自治区人民政府发展改革部门备案。
备案报送路径与载明机关
-/
def check_3afcb192b6e7_9 : Rule :=
  ⟨"自治区通信管理机构根据国家信息通信行业发展规划、自治区信息化发展规划，组织编制自治区通信行业发展规划和通信设施建设专项规划，经征求有关部门意见后发布实施，并报", "自治区人民政府发展改革部门", .department⟩
theorem rule_3afcb192b6e7_9 (e : Evidence) :
    review check_3afcb192b6e7_9 e = .matched ↔ confirmed check_3afcb192b6e7_9 e :=
  matched_iff check_3afcb192b6e7_9 e
example : tests check_3afcb192b6e7_9 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
