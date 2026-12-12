import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第十八条（节选）　违反本办法第十五条规定实施乱收费的，由行政监察机关责令退还，
明示承办与办理环节
-/
def check_214e34e24580_18 : Rule :=
  ⟨"违反本办法第十五条规定实施乱收费的，", false, .body, "行政监察机关", .order, "责令退还"⟩
theorem rule_214e34e24580_18 (e : Evidence) :
    review check_214e34e24580_18 e = .matched ↔ confirmed check_214e34e24580_18 e :=
  matched_iff check_214e34e24580_18 e
example : tests check_214e34e24580_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第四十六条（节选）　由住房城乡建设行政主管部门责令限期改正；
明示承办与办理环节
-/
def check_9dc7230bb69a_46 : Rule :=
  ⟨"", false, .department, "住房城乡建设行政主管部门", .order, "责令限期改正"⟩
theorem rule_9dc7230bb69a_46 (e : Evidence) :
    review check_9dc7230bb69a_46 e = .matched ↔ confirmed check_9dc7230bb69a_46 e :=
  matched_iff check_9dc7230bb69a_46 e
example : tests check_9dc7230bb69a_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第十五条（节选）　市、区县人民政府有关部门审批、核准或者备案的生产建设项目，其水土保持方案由同级行政审批服务部门审批。
明示承办与办理环节
-/
def check_24f50eb6686a_15 : Rule :=
  ⟨"市、区县人民政府有关部门审批、核准或者备案的生产建设项目，其水土保持方案", false, .department, "同级行政审批服务部门", .approval, "审批"⟩
theorem rule_24f50eb6686a_15 (e : Evidence) :
    review check_24f50eb6686a_15 e = .matched ↔ confirmed check_24f50eb6686a_15 e :=
  matched_iff check_24f50eb6686a_15 e
example : tests check_24f50eb6686a_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第三十六条（节选）　违反本办法第十八条规定，集中式供水单位、二次供水单位、现制现售饮用水经营者、涉水产品生产企业安排未取得有效健康合格证明的人员直接从事供、管水工作或者水质处理器（材料）生产的，由卫生健康主管部门责令限期改正，
明示承办与办理环节
-/
def check_7b057df54041_36 : Rule :=
  ⟨"违反本办法第十八条规定，集中式供水单位、二次供水单位、现制现售饮用水经营者、涉水产品生产企业安排未取得有效健康合格证明的人员直接从事供、管水工作或者水质处理器（材料）生产的，", false, .department, "卫生健康主管部门", .order, "责令限期改正"⟩
theorem rule_7b057df54041_36 (e : Evidence) :
    review check_7b057df54041_36 e = .matched ↔ confirmed check_7b057df54041_36 e :=
  matched_iff check_7b057df54041_36 e
example : tests check_7b057df54041_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第四十六条（节选）　在矛盾纠纷化解过程中，当事人扰乱工作秩序，侮辱工作人员和对方当事人，损毁公私财物的，由有权机关依法处理。
明示承办与办理环节
-/
def check_20d9fd2edc59_46 : Rule :=
  ⟨"在矛盾纠纷化解过程中，当事人扰乱工作秩序，侮辱工作人员和对方当事人，损毁公私财物的，", false, .body, "有权机关", .response, "依法处理"⟩
theorem rule_20d9fd2edc59_46 (e : Evidence) :
    review check_20d9fd2edc59_46 e = .matched ↔ confirmed check_20d9fd2edc59_46 e :=
  matched_iff check_20d9fd2edc59_46 e
example : tests check_20d9fd2edc59_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第四十二条（节选）　违反本条例规定，使用国家、省列入淘汰目录的生产工艺或者用能设备的，由发展改革部门责令停止使用，
明示承办与办理环节
-/
def check_95c5e029e881_42 : Rule :=
  ⟨"违反本条例规定，使用国家、省列入淘汰目录的生产工艺或者用能设备的，", false, .department, "发展改革部门", .order, "责令停止使用"⟩
theorem rule_95c5e029e881_42 (e : Evidence) :
    review check_95c5e029e881_42 e = .matched ↔ confirmed check_95c5e029e881_42 e :=
  matched_iff check_95c5e029e881_42 e
example : tests check_95c5e029e881_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第四十三条（节选）　违反本条例规定，生产单位超过单位产品能耗限额标准用能的，由发展改革部门责令限期治理。
明示承办与办理环节
-/
def check_95c5e029e881_43 : Rule :=
  ⟨"违反本条例规定，生产单位超过单位产品能耗限额标准用能的，", false, .department, "发展改革部门", .order, "责令限期治理"⟩
theorem rule_95c5e029e881_43 (e : Evidence) :
    review check_95c5e029e881_43 e = .matched ↔ confirmed check_95c5e029e881_43 e :=
  matched_iff check_95c5e029e881_43 e
example : tests check_95c5e029e881_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
