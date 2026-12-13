import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第四十六条（节选）　省人民政府市场监督管理部门会同有关部门指导南沙食品生产经营者建立完善食品安全追溯体系。
会同机构与办理环节
-/
def check_c761efce7b55_46 : Rule :=
  ⟨"省人民政府市场监督管理部门", "有关部门", "指导南沙食品生产经营者建立完善食品安全追溯体系", false⟩
theorem rule_c761efce7b55_46 (e : Evidence) :
    review check_c761efce7b55_46 e = .matched ↔ confirmed check_c761efce7b55_46 e :=
  matched_iff check_c761efce7b55_46 e
example : tests check_c761efce7b55_46 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第十三条（节选）　公需科目由省人民政府人力资源和社会保障主管部门会同有关行政部门、行业组织确定，
会同机构与办理环节
-/
def check_b2edb1bc5388_13 : Rule :=
  ⟨"公需科目由省人民政府人力资源和社会保障主管部门", "有关行政部门、行业组织", "确定", false⟩
theorem rule_b2edb1bc5388_13 (e : Evidence) :
    review check_b2edb1bc5388_13 e = .matched ↔ confirmed check_b2edb1bc5388_13 e :=
  matched_iff check_b2edb1bc5388_13 e
example : tests check_b2edb1bc5388_13 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广东省促进粤港澳气象合作发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48dd019471bc
原文节选
第十二条（节选）　省气象主管机构会同省人民政府有关部门加强本省气象信息基础设施建设，
会同机构与办理环节
-/
def check_4559c37c485e_12 : Rule :=
  ⟨"省气象主管机构", "省人民政府有关部门", "加强本省气象信息基础设施建设", false⟩
theorem rule_4559c37c485e_12 (e : Evidence) :
    review check_4559c37c485e_12 e = .matched ↔ confirmed check_4559c37c485e_12 e :=
  matched_iff check_4559c37c485e_12 e
example : tests check_4559c37c485e_12 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第四条（节选）　省人民政府住房城乡建设主管部门会同文物主管部门负责全省历史文化名城、名镇、名村保护利用工作的指导、监督和管理，
会同机构与办理环节
-/
def check_4d2c208bd80d_4 : Rule :=
  ⟨"省人民政府住房城乡建设主管部门", "文物主管部门", "负责全省历史文化名城、名镇、名村保护利用工作的指导、监督和管理", false⟩
theorem rule_4d2c208bd80d_4 (e : Evidence) :
    review check_4d2c208bd80d_4 e = .matched ↔ confirmed check_4d2c208bd80d_4 e :=
  matched_iff check_4d2c208bd80d_4 e
example : tests check_4d2c208bd80d_4 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第四十八条（节选）　宗教团体、宗教活动场所违反本条例第三十二条第二款规定，超出宗教活动场所容纳规模举行第三十二条第一款规定外的宗教活动不备案的，由宗教事务部门会同相关部门责令停止活动；
会同机构与办理环节
-/
def check_64a6d65d61f0_48 : Rule :=
  ⟨"宗教团体、宗教活动场所违反本条例第三十二条第二款规定，超出宗教活动场所容纳规模举行第三十二条第一款规定外的宗教活动不备案的，由宗教事务部门", "相关部门", "责令停止活动", false⟩
theorem rule_64a6d65d61f0_48 (e : Evidence) :
    review check_64a6d65d61f0_48 e = .matched ↔ confirmed check_64a6d65d61f0_48 e :=
  matched_iff check_64a6d65d61f0_48 e
example : tests check_64a6d65d61f0_48 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第十四条（节选）　工会会同用人单位加强对职工的思想政治引领，
会同机构与办理环节
-/
def check_9aa041a76dfb_14 : Rule :=
  ⟨"工会", "用人单位", "加强对职工的思想政治引领", false⟩
theorem rule_9aa041a76dfb_14 (e : Evidence) :
    review check_9aa041a76dfb_14 e = .matched ↔ confirmed check_9aa041a76dfb_14 e :=
  matched_iff check_9aa041a76dfb_14 e
example : tests check_9aa041a76dfb_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第九条（节选）　国有水利工程的项目性质分类，由水行政主管部门会同有关部门划定。
会同机构与办理环节
-/
def check_986893156eb5_9 : Rule :=
  ⟨"国有水利工程的项目性质分类，由水行政主管部门", "有关部门", "划定", false⟩
theorem rule_986893156eb5_9 (e : Evidence) :
    review check_986893156eb5_9 e = .matched ↔ confirmed check_986893156eb5_9 e :=
  matched_iff check_986893156eb5_9 e
example : tests check_986893156eb5_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第二十二条（节选）　河道采砂开采权出让收入使用管理办法由地级以上市、县级人民政府财政部门会同同级水行政主管部门拟订并报本级人民政府批准。
会同机构与办理环节
-/
def check_bdb86caab565_22 : Rule :=
  ⟨"河道采砂开采权出让收入使用管理办法由地级以上市、县级人民政府财政部门", "同级水行政主管部门", "拟订并报本级人民政府批准", false⟩
theorem rule_bdb86caab565_22 (e : Evidence) :
    review check_bdb86caab565_22 e = .matched ↔ confirmed check_bdb86caab565_22 e :=
  matched_iff check_bdb86caab565_22 e
example : tests check_bdb86caab565_22 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第六条（节选）　省人民政府财政部门会同省人民政府价格主管部门负责行政事业性收费项目管理，
会同机构与办理环节
-/
def check_89d8cbfbea7f_6 : Rule :=
  ⟨"省人民政府财政部门", "省人民政府价格主管部门", "负责行政事业性收费项目管理", false⟩
theorem rule_89d8cbfbea7f_6 (e : Evidence) :
    review check_89d8cbfbea7f_6 e = .matched ↔ confirmed check_89d8cbfbea7f_6 e :=
  matched_iff check_89d8cbfbea7f_6 e
example : tests check_89d8cbfbea7f_6 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第十四条（节选）　在汛期，需要在河道管理范围内施工的水利、电力、通信、交通等建设工程，工程建设单位应当会同工程设计单位和施工单位制定年度工程度汛方案，
会同机构与办理环节
-/
def check_86217c80e785_14 : Rule :=
  ⟨"在汛期，需要在河道管理范围内施工的水利、电力、通信、交通等建设工程，工程建设单位应当", "工程设计单位和施工单位", "制定年度工程度汛方案", false⟩
theorem rule_86217c80e785_14 (e : Evidence) :
    review check_86217c80e785_14 e = .matched ↔ confirmed check_86217c80e785_14 e :=
  matched_iff check_86217c80e785_14 e
example : tests check_86217c80e785_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第四十二条（节选）　省人民政府食品安全监督管理部门会同其他有关部门建立食品全程追溯协作机制，
会同机构与办理环节
-/
def check_963e732d8d37_42 : Rule :=
  ⟨"省人民政府食品安全监督管理部门", "其他有关部门", "建立食品全程追溯协作机制", false⟩
theorem rule_963e732d8d37_42 (e : Evidence) :
    review check_963e732d8d37_42 e = .matched ↔ confirmed check_963e732d8d37_42 e :=
  matched_iff check_963e732d8d37_42 e
example : tests check_963e732d8d37_42 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
