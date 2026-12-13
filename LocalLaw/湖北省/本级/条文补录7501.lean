import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第四十二条（节选）　建立扶贫资金绩效考评机制，财政、扶贫开发主管部门会同有关部门对财政扶贫资金绩效进行考核评价。
会同机构与办理环节
-/
def check_26c40f5c1c83_42 : Rule :=
  ⟨"建立扶贫资金绩效考评机制，财政、扶贫开发主管部门", "有关部门", "对财政扶贫资金绩效进行考核评价", false⟩
theorem rule_26c40f5c1c83_42 (e : Evidence) :
    review check_26c40f5c1c83_42 e = .matched ↔ confirmed check_26c40f5c1c83_42 e :=
  matched_iff check_26c40f5c1c83_42 e
example : tests check_26c40f5c1c83_42 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第十三条（节选）　县级以上人民政府广播电视行政部门会同发展改革、建设等部门编制广播电视传输覆盖网专项规划，
会同机构与办理环节
-/
def check_361ff688f952_13 : Rule :=
  ⟨"县级以上人民政府广播电视行政部门", "发展改革、建设等部门", "编制广播电视传输覆盖网专项规划", false⟩
theorem rule_361ff688f952_13 (e : Evidence) :
    review check_361ff688f952_13 e = .matched ↔ confirmed check_361ff688f952_13 e :=
  matched_iff check_361ff688f952_13 e
example : tests check_361ff688f952_13 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第八条（节选）　全省航道规划由省人民政府交通运输主管部门会同发展改革、水行政等部门编制，
会同机构与办理环节
-/
def check_9e49b8e8a7f1_8 : Rule :=
  ⟨"全省航道规划由省人民政府交通运输主管部门", "发展改革、水行政等部门", "编制", false⟩
theorem rule_9e49b8e8a7f1_8 (e : Evidence) :
    review check_9e49b8e8a7f1_8 e = .matched ↔ confirmed check_9e49b8e8a7f1_8 e :=
  matched_iff check_9e49b8e8a7f1_8 e
example : tests check_9e49b8e8a7f1_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第十七条（节选）　省人民政府水行政主管部门会同有关行业主管部门制定节水型社会示范区和节水载体建设标准，
会同机构与办理环节
-/
def check_bc94d2a8ca32_17 : Rule :=
  ⟨"省人民政府水行政主管部门", "有关行业主管部门", "制定节水型社会示范区和节水载体建设标准", false⟩
theorem rule_bc94d2a8ca32_17 (e : Evidence) :
    review check_bc94d2a8ca32_17 e = .matched ↔ confirmed check_bc94d2a8ca32_17 e :=
  matched_iff check_bc94d2a8ca32_17 e
example : tests check_bc94d2a8ca32_17 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第五十一条（节选）　县级以上人民政府卫生健康主管部门会同同级食品安全监督管理等部门建立食品安全风险监测数据通报、会商机制，
会同机构与办理环节
-/
def check_73230c315ebb_51 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门", "同级食品安全监督管理等部门", "建立食品安全风险监测数据通报、会商机制", false⟩
theorem rule_73230c315ebb_51 (e : Evidence) :
    review check_73230c315ebb_51 e = .matched ↔ confirmed check_73230c315ebb_51 e :=
  matched_iff check_73230c315ebb_51 e
example : tests check_73230c315ebb_51 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
