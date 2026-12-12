import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第七条（节选）　鼓励保险机构创新保险产品，实施差异化保险费率，为出租汽车营运提供风险保障。
政策表述与事项
-/
def check_f6201bbfb285_7 : Rule := ⟨"", [.encourage], .none, "保险机构创新保险产品，实施差异化保险费率，为出租汽车营运提供风险保障"⟩
theorem rule_f6201bbfb285_7 (e : Evidence) (cs : List Claim) :
    review check_f6201bbfb285_7 e cs = .matchesText ↔ applies check_f6201bbfb285_7 e cs :=
  matches_iff check_f6201bbfb285_7 e cs
example : tests check_f6201bbfb285_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第五条（节选）　倡导家庭成员与老年人共同生活或者就近居住。
政策表述与事项
-/
def check_85b183fcd6e9_5 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_85b183fcd6e9_5 (e : Evidence) (cs : List Claim) :
    review check_85b183fcd6e9_5 e cs = .matchesText ↔ applies check_85b183fcd6e9_5 e cs :=
  matches_iff check_85b183fcd6e9_5 e cs
example : tests check_85b183fcd6e9_5 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第十条（节选）　倡导国家机关工作人员、企业事业单位职工和在校学生参加居家养老志愿服务活动。
政策表述与事项
-/
def check_85b183fcd6e9_10 : Rule := ⟨"", [.advocate], .none, "国家机关工作人员、企业事业单位职工和在校学生参加居家养老志愿服务活动"⟩
theorem rule_85b183fcd6e9_10 (e : Evidence) (cs : List Claim) :
    review check_85b183fcd6e9_10 e cs = .matchesText ↔ applies check_85b183fcd6e9_10 e cs :=
  matches_iff check_85b183fcd6e9_10 e cs
example : tests check_85b183fcd6e9_10 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第六条（节选）　鼓励和支持企事业单位、社会组织、公民发挥各自优势，结合实际，积极参与文明行为促进工作。
政策表述与事项
-/
def check_93f0a4f444e3_6 : Rule := ⟨"", [.encourage, .support], .none, "企事业单位、社会组织、公民发挥各自优势，结合实际，积极参与文明行为促进工作"⟩
theorem rule_93f0a4f444e3_6 (e : Evidence) (cs : List Claim) :
    review check_93f0a4f444e3_6 e cs = .matchesText ↔ applies check_93f0a4f444e3_6 e cs :=
  matches_iff check_93f0a4f444e3_6 e cs
example : tests check_93f0a4f444e3_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第二十一条（节选）　鼓励企事业单位、社会组织为慈善公益、志愿服务等活动提供便利，并减免相关费用。
政策表述与事项
-/
def check_93f0a4f444e3_21 : Rule := ⟨"", [.encourage], .none, "企事业单位、社会组织为慈善公益、志愿服务等活动提供便利，并减免相关费用"⟩
theorem rule_93f0a4f444e3_21 (e : Evidence) (cs : List Claim) :
    review check_93f0a4f444e3_21 e cs = .matchesText ↔ applies check_93f0a4f444e3_21 e cs :=
  matches_iff check_93f0a4f444e3_21 e cs
example : tests check_93f0a4f444e3_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第二十四条（节选）　鼓励国家机关、企事业单位和社会组织在招录人员时，优先录用、聘用道德模范、文明市民、优秀志愿者等荣誉称号获得者。
政策表述与事项
-/
def check_93f0a4f444e3_24 : Rule := ⟨"", [.encourage], .none, "国家机关、企事业单位和社会组织在招录人员时，优先录用、聘用道德模范、文明市民、优秀志愿者等荣誉称号获得者"⟩
theorem rule_93f0a4f444e3_24 (e : Evidence) (cs : List Claim) :
    review check_93f0a4f444e3_24 e cs = .matchesText ↔ applies check_93f0a4f444e3_24 e cs :=
  matches_iff check_93f0a4f444e3_24 e cs
example : tests check_93f0a4f444e3_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第二十七条（节选）　鼓励小区业主通过共同制定管理规约等形式，约定本物业管理区域内文明行为准则。
政策表述与事项
-/
def check_93f0a4f444e3_27 : Rule := ⟨"", [.encourage], .none, "小区业主通过共同制定管理规约等形式，约定本物业管理区域内文明行为准则"⟩
theorem rule_93f0a4f444e3_27 (e : Evidence) (cs : List Claim) :
    review check_93f0a4f444e3_27 e cs = .matchesText ↔ applies check_93f0a4f444e3_27 e cs :=
  matches_iff check_93f0a4f444e3_27 e cs
example : tests check_93f0a4f444e3_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
原文节选
第十三条（节选）　鼓励保险机构推广海岛民宿退订险等保险产品，创新开发防范海岛民宿经营风险的保险。
政策表述与事项
-/
def check_2c5f88ec1d8a_13 : Rule := ⟨"", [.encourage], .none, "保险机构推广海岛民宿退订险等保险产品，创新开发防范海岛民宿经营风险的保险"⟩
theorem rule_2c5f88ec1d8a_13 (e : Evidence) (cs : List Claim) :
    review check_2c5f88ec1d8a_13 e cs = .matchesText ↔ applies check_2c5f88ec1d8a_13 e cs :=
  matches_iff check_2c5f88ec1d8a_13 e cs
example : tests check_2c5f88ec1d8a_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第二十五条（节选）　鼓励将危险废物在本市就近处置，减少和避免转运过程产生的环境风险。
政策表述与事项
-/
def check_490b523c692c_25 : Rule := ⟨"", [.encourage], .none, "将危险废物在本市就近处置，减少和避免转运过程产生的环境风险"⟩
theorem rule_490b523c692c_25 (e : Evidence) (cs : List Claim) :
    review check_490b523c692c_25 e cs = .matchesText ↔ applies check_490b523c692c_25 e cs :=
  matches_iff check_490b523c692c_25 e cs
example : tests check_490b523c692c_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第十四条（节选）　鼓励企业、高等院校、科研机构等联合举办研究开发机构，或者采取委托开发、联合开发、共建经济实体和产学研战略联盟等方式，加强产学研合作。
政策表述与事项
-/
def check_f721f1f9ba54_14 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构等联合举办研究开发机构，或者采取委托开发、联合开发、共建经济实体和产学研战略联盟等方式，加强产学研合作"⟩
theorem rule_f721f1f9ba54_14 (e : Evidence) (cs : List Claim) :
    review check_f721f1f9ba54_14 e cs = .matchesText ↔ applies check_f721f1f9ba54_14 e cs :=
  matches_iff check_f721f1f9ba54_14 e cs
example : tests check_f721f1f9ba54_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第十五条（节选）　鼓励企业、高等院校、科研机构和其他组织及个人，围绕海洋经济发展关键技术问题，在海洋资源开发利用、海洋安全和环境保护、海洋工程技术等领域加强技术研究开发。
政策表述与事项
-/
def check_f721f1f9ba54_15 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构和其他组织及个人，围绕海洋经济发展关键技术问题，在海洋资源开发利用、海洋安全和环境保护、海洋工程技术等领域加强技术研究开发"⟩
theorem rule_f721f1f9ba54_15 (e : Evidence) (cs : List Claim) :
    review check_f721f1f9ba54_15 e cs = .matchesText ↔ applies check_f721f1f9ba54_15 e cs :=
  matches_iff check_f721f1f9ba54_15 e cs
example : tests check_f721f1f9ba54_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第十六条（节选）　鼓励和支持企业、高等院校、科研机构和其他组织及个人通过取得、运用专利权、著作权、商标权等知识产权，保护其创新成果。
政策表述与事项
-/
def check_f721f1f9ba54_16 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校、科研机构和其他组织及个人通过取得、运用专利权、著作权、商标权等知识产权，保护其创新成果"⟩
theorem rule_f721f1f9ba54_16 (e : Evidence) (cs : List Claim) :
    review check_f721f1f9ba54_16 e cs = .matchesText ↔ applies check_f721f1f9ba54_16 e cs :=
  matches_iff check_f721f1f9ba54_16 e cs
example : tests check_f721f1f9ba54_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第二十一条（节选）　鼓励和支持本市高等院校对学科专业实行动态调整，推动与本市产业需求相适应的人才培养，促进交叉学科发展，提高人才培养质量。
政策表述与事项
-/
def check_f721f1f9ba54_21 : Rule := ⟨"", [.encourage, .support], .none, "本市高等院校对学科专业实行动态调整，推动与本市产业需求相适应的人才培养，促进交叉学科发展，提高人才培养质量"⟩
theorem rule_f721f1f9ba54_21 (e : Evidence) (cs : List Claim) :
    review check_f721f1f9ba54_21 e cs = .matchesText ↔ applies check_f721f1f9ba54_21 e cs :=
  matches_iff check_f721f1f9ba54_21 e cs
example : tests check_f721f1f9ba54_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第二十二条（节选）　鼓励和支持企业、高等院校、科研机构和其他组织互设人才流动岗位，促进人才双向交流，培养科技创新人才。
政策表述与事项
-/
def check_f721f1f9ba54_22 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校、科研机构和其他组织互设人才流动岗位，促进人才双向交流，培养科技创新人才"⟩
theorem rule_f721f1f9ba54_22 (e : Evidence) (cs : List Claim) :
    review check_f721f1f9ba54_22 e cs = .matchesText ↔ applies check_f721f1f9ba54_22 e cs :=
  matches_iff check_f721f1f9ba54_22 e cs
example : tests check_f721f1f9ba54_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第十七条（节选）　鼓励和支持乡镇人民政府、街道办事处、村(居)民委员会组织辖区内的社会组织、物业服务人和党员干部、人大代表、政协委员、法律工作者、社会工作者、志愿者、个体工商户以及有特长的居民等组成网格特色服务团队,为群众提供相关服务。
政策表述与事项
-/
def check_17ccaf099dbb_17 : Rule := ⟨"", [.encourage, .support], .none, "乡镇人民政府、街道办事处、村(居)民委员会组织辖区内的社会组织、物业服务人和党员干部、人大代表、政协委员、法律工作者、社会工作者、志愿者、个体工商户以及有特长的居民等组成网格特色服务团队,为群众提供相关服务"⟩
theorem rule_17ccaf099dbb_17 (e : Evidence) (cs : List Claim) :
    review check_17ccaf099dbb_17 e cs = .matchesText ↔ applies check_17ccaf099dbb_17 e cs :=
  matches_iff check_17ccaf099dbb_17 e cs
example : tests check_17ccaf099dbb_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
