import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第二十七条（节选）　市财政局应当按年度编制以权责发生制为基础的市人民政府综合财务报告，报告政府整体财务状况、运行情况和财政中长期规划，报市人大常委会备案。
备案报送路径与载明机关
-/
def check_55f0e797b17b_27 : Rule :=
  ⟨"市财政局应当按年度编制以权责发生制为基础的市人民政府综合财务报告，报告政府整体财务状况、运行情况和财政中长期规划，报", "市人大常委会", .standing⟩
theorem rule_55f0e797b17b_27 (e : Evidence) :
    review check_55f0e797b17b_27 e = .matched ↔ confirmed check_55f0e797b17b_27 e :=
  matched_iff check_55f0e797b17b_27 e
example : tests check_55f0e797b17b_27 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第十二条（节选）　建设单位应将城市排水建设工程竣工资料按规定报水务行政主管部门备案。
备案报送路径与载明机关
-/
def check_50a753d7c8bd_12 : Rule :=
  ⟨"建设单位应将城市排水建设工程竣工资料按规定报", "水务行政主管部门", .department⟩
theorem rule_50a753d7c8bd_12 (e : Evidence) :
    review check_50a753d7c8bd_12 e = .matched ↔ confirmed check_50a753d7c8bd_12 e :=
  matched_iff check_50a753d7c8bd_12 e
example : tests check_50a753d7c8bd_12 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
