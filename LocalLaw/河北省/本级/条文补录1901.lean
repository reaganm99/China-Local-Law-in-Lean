import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第三十三条（节选）　支持在自贸试验区建设国家进口高端装备再制造产业示范园区，试点数控机床、石油钻采产品等高附加值大型成套设备以及关键零部件进口再制造。
政策表述与事项
-/
def check_655c23a0381a_33 : Rule := ⟨"", [.support], .none, "在自贸试验区建设国家进口高端装备再制造产业示范园区，试点数控机床、石油钻采产品等高附加值大型成套设备以及关键零部件进口再制造"⟩
theorem rule_655c23a0381a_33 (e : Evidence) (cs : List Claim) :
    review check_655c23a0381a_33 e cs = .matchesText ↔ applies check_655c23a0381a_33 e cs :=
  matches_iff check_655c23a0381a_33 e cs
example : tests check_655c23a0381a_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第四十六条（节选）　鼓励自贸试验区内企业申请国际通行的环境和能源管理体系认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放。
政策表述与事项
-/
def check_655c23a0381a_46 : Rule := ⟨"", [.encourage], .none, "自贸试验区内企业申请国际通行的环境和能源管理体系认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放"⟩
theorem rule_655c23a0381a_46 (e : Evidence) (cs : List Claim) :
    review check_655c23a0381a_46 e cs = .matchesText ↔ applies check_655c23a0381a_46 e cs :=
  matches_iff check_655c23a0381a_46 e cs
example : tests check_655c23a0381a_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第八条（节选）　鼓励企业建立健全专利管理体系，增加研究开发专利技术及产品的投入，促进企业职工和技术人员发明创造，加强科技研发和创新能力。
政策表述与事项
-/
def check_d0d27f7af7c3_8 : Rule := ⟨"", [.encourage], .none, "企业建立健全专利管理体系，增加研究开发专利技术及产品的投入，促进企业职工和技术人员发明创造，加强科技研发和创新能力"⟩
theorem rule_d0d27f7af7c3_8 (e : Evidence) (cs : List Claim) :
    review check_d0d27f7af7c3_8 e cs = .matchesText ↔ applies check_d0d27f7af7c3_8 e cs :=
  matches_iff check_d0d27f7af7c3_8 e cs
example : tests check_d0d27f7af7c3_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第九条（节选）　鼓励、支持研究开发机构、高等院校、中等职业学校与企业采取联合建立研究开发平台、技术转移机构或者技术创新联盟等多种产学研合作方式，发挥企业在发明创造方向选择、专利运用中的主导作用，促进专利资源的利用，实现专利技术产业化。
政策表述与事项
-/
def check_d0d27f7af7c3_9 : Rule := ⟨"", [.encourage, .support], .none, "研究开发机构、高等院校、中等职业学校与企业采取联合建立研究开发平台、技术转移机构或者技术创新联盟等多种产学研合作方式，发挥企业在发明创造方向选择、专利运用中的主导作用，促进专利资源的利用，实现专利技术产业化"⟩
theorem rule_d0d27f7af7c3_9 (e : Evidence) (cs : List Claim) :
    review check_d0d27f7af7c3_9 e cs = .matchesText ↔ applies check_d0d27f7af7c3_9 e cs :=
  matches_iff check_d0d27f7af7c3_9 e cs
example : tests check_d0d27f7af7c3_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第十八条（节选）　鼓励、支持拥有相关专利的单位和个人进行专利交叉许可，促进专利资源的共享和保护。
政策表述与事项
-/
def check_d0d27f7af7c3_18 : Rule := ⟨"", [.encourage, .support], .none, "拥有相关专利的单位和个人进行专利交叉许可，促进专利资源的共享和保护"⟩
theorem rule_d0d27f7af7c3_18 (e : Evidence) (cs : List Claim) :
    review check_d0d27f7af7c3_18 e cs = .matchesText ↔ applies check_d0d27f7af7c3_18 e cs :=
  matches_iff check_d0d27f7af7c3_18 e cs
example : tests check_d0d27f7af7c3_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第二十四条（节选）　支持中药生产企业装备升级、技术集成和工艺创新，加速中药生产工艺、流程的标准化、现代化，构建中药质量控制体系。
政策表述与事项
-/
def check_d4b8ae194634_24 : Rule := ⟨"", [.support], .none, "中药生产企业装备升级、技术集成和工艺创新，加速中药生产工艺、流程的标准化、现代化，构建中药质量控制体系"⟩
theorem rule_d4b8ae194634_24 (e : Evidence) (cs : List Claim) :
    review check_d4b8ae194634_24 e cs = .matchesText ↔ applies check_d4b8ae194634_24 e cs :=
  matches_iff check_d4b8ae194634_24 e cs
example : tests check_d4b8ae194634_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第十八条（节选）　鼓励高等学校、科研机构、投融资机构和企业投资建设创业园、小型微型企业创业创新示范基地、孵化基地、众创空间等，为小型微型企业提供生产经营场地和服务。
政策表述与事项
-/
def check_8d41e432a84e_18 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构、投融资机构和企业投资建设创业园、小型微型企业创业创新示范基地、孵化基地、众创空间等，为小型微型企业提供生产经营场地和服务"⟩
theorem rule_8d41e432a84e_18 (e : Evidence) (cs : List Claim) :
    review check_8d41e432a84e_18 e cs = .matchesText ↔ applies check_8d41e432a84e_18 e cs :=
  matches_iff check_8d41e432a84e_18 e cs
example : tests check_8d41e432a84e_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第二十四条（节选）　鼓励中小企业投保知识产权保险，防范知识产权风险。
政策表述与事项
-/
def check_8d41e432a84e_24 : Rule := ⟨"", [.encourage], .none, "中小企业投保知识产权保险，防范知识产权风险"⟩
theorem rule_8d41e432a84e_24 (e : Evidence) (cs : List Claim) :
    review check_8d41e432a84e_24 e cs = .matchesText ↔ applies check_8d41e432a84e_24 e cs :=
  matches_iff check_8d41e432a84e_24 e cs
example : tests check_8d41e432a84e_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第二十九条（节选）　鼓励有条件的县级以上人民政府设立中小企业信贷风险补偿资金，对提供中小企业融资服务的银行、担保、保险等金融机构给予贷款风险补偿。
政策表述与资格
-/
def check_8d41e432a84e_29 : Rule := ⟨"", [.encourage], .qualification "有条件的", "县级以上人民政府设立中小企业信贷风险补偿资金，对提供中小企业融资服务的银行、担保、保险等金融机构给予贷款风险补偿"⟩
theorem rule_8d41e432a84e_29 (e : Evidence) (cs : List Claim) :
    review check_8d41e432a84e_29 e cs = .matchesText ↔ applies check_8d41e432a84e_29 e cs :=
  matches_iff check_8d41e432a84e_29 e cs
example : tests check_8d41e432a84e_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第三十五条（节选）　鼓励保险机构依法推广信用保险和贷款保证保险等业务，开发适应中小企业需求特点的保险产品，提高小型微型企业信用保险和贷款保证保险覆盖率。
政策表述与事项
-/
def check_8d41e432a84e_35 : Rule := ⟨"", [.encourage], .none, "保险机构依法推广信用保险和贷款保证保险等业务，开发适应中小企业需求特点的保险产品，提高小型微型企业信用保险和贷款保证保险覆盖率"⟩
theorem rule_8d41e432a84e_35 (e : Evidence) (cs : List Claim) :
    review check_8d41e432a84e_35 e cs = .matchesText ↔ applies check_8d41e432a84e_35 e cs :=
  matches_iff check_8d41e432a84e_35 e cs
example : tests check_8d41e432a84e_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第二十条（节选）　鼓励开展人力资源区域合作与交流，搭建招才引智、交流展示和人力资源服务创新发展平台，提升人力资源服务业发展水平。
政策表述与事项
-/
def check_5e84e09d7002_20 : Rule := ⟨"", [.encourage], .none, "开展人力资源区域合作与交流，搭建招才引智、交流展示和人力资源服务创新发展平台，提升人力资源服务业发展水平"⟩
theorem rule_5e84e09d7002_20 (e : Evidence) (cs : List Claim) :
    review check_5e84e09d7002_20 e cs = .matchesText ↔ applies check_5e84e09d7002_20 e cs :=
  matches_iff check_5e84e09d7002_20 e cs
example : tests check_5e84e09d7002_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第三十三条（节选）　鼓励和支持人力资源服务机构通过兼并、收购、重组、联盟等方式扩大规模，完善服务。
政策表述与事项
-/
def check_5e84e09d7002_33 : Rule := ⟨"", [.encourage, .support], .none, "人力资源服务机构通过兼并、收购、重组、联盟等方式扩大规模，完善服务"⟩
theorem rule_5e84e09d7002_33 (e : Evidence) (cs : List Claim) :
    review check_5e84e09d7002_33 e cs = .matchesText ↔ applies check_5e84e09d7002_33 e cs :=
  matches_iff check_5e84e09d7002_33 e cs
example : tests check_5e84e09d7002_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第三十四条（节选）　鼓励人力资源服务机构以市场需求为导向，加强人力资源服务标准、模式、技术等方面的研发和应用，利用人工智能、区块链、大数据、云计算等新技术，开展高级人才寻访、人力资源测评和人力资源管理咨询等服务，推进人力资源服务业创新发展。
政策表述与事项
-/
def check_5e84e09d7002_34 : Rule := ⟨"", [.encourage], .none, "人力资源服务机构以市场需求为导向，加强人力资源服务标准、模式、技术等方面的研发和应用，利用人工智能、区块链、大数据、云计算等新技术，开展高级人才寻访、人力资源测评和人力资源管理咨询等服务，推进人力资源服务业创新发展"⟩
theorem rule_5e84e09d7002_34 (e : Evidence) (cs : List Claim) :
    review check_5e84e09d7002_34 e cs = .matchesText ↔ applies check_5e84e09d7002_34 e cs :=
  matches_iff check_5e84e09d7002_34 e cs
example : tests check_5e84e09d7002_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第十七条（节选）　鼓励施工企业将一部分技能水平高的农民工招用为自有工人，不断扩大自有工人队伍。
政策表述与事项
-/
def check_3689c9359565_17 : Rule := ⟨"", [.encourage], .none, "施工企业将一部分技能水平高的农民工招用为自有工人，不断扩大自有工人队伍"⟩
theorem rule_3689c9359565_17 (e : Evidence) (cs : List Claim) :
    review check_3689c9359565_17 e cs = .matchesText ↔ applies check_3689c9359565_17 e cs :=
  matches_iff check_3689c9359565_17 e cs
example : tests check_3689c9359565_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第五条（节选）　鼓励个人采取绿色消费、绿色餐饮方式，培养节约用餐消费习惯。
政策表述与事项
-/
def check_18b160e79133_5 : Rule := ⟨"", [.encourage], .none, "个人采取绿色消费、绿色餐饮方式，培养节约用餐消费习惯"⟩
theorem rule_18b160e79133_5 (e : Evidence) (cs : List Claim) :
    review check_18b160e79133_5 e cs = .matchesText ↔ applies check_18b160e79133_5 e cs :=
  matches_iff check_18b160e79133_5 e cs
example : tests check_18b160e79133_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第十条（节选）　鼓励和支持运用新技术、新工艺、新装备推进厉行节约、反对餐饮浪费工作，将信息技术、物联网、人工智能和现代餐饮管理相结合，推进智慧食堂、智慧餐厅建设，提高节约用餐管理数字化、智能化水平。
政策表述与事项
-/
def check_18b160e79133_10 : Rule := ⟨"", [.encourage, .support], .none, "运用新技术、新工艺、新装备推进厉行节约、反对餐饮浪费工作，将信息技术、物联网、人工智能和现代餐饮管理相结合，推进智慧食堂、智慧餐厅建设，提高节约用餐管理数字化、智能化水平"⟩
theorem rule_18b160e79133_10 (e : Evidence) (cs : List Claim) :
    review check_18b160e79133_10 e cs = .matchesText ↔ applies check_18b160e79133_10 e cs :=
  matches_iff check_18b160e79133_10 e cs
example : tests check_18b160e79133_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
原文节选
第十五条（节选）　鼓励家庭自觉践行勤俭持家、艰苦奋斗理念，树立良好家风，培养子女节约粮食、反对浪费意识，把节俭节约融入日常生活各方面。
政策表述与事项
-/
def check_18b160e79133_15 : Rule := ⟨"", [.encourage], .none, "家庭自觉践行勤俭持家、艰苦奋斗理念，树立良好家风，培养子女节约粮食、反对浪费意识，把节俭节约融入日常生活各方面"⟩
theorem rule_18b160e79133_15 (e : Evidence) (cs : List Claim) :
    review check_18b160e79133_15 e cs = .matchesText ↔ applies check_18b160e79133_15 e cs :=
  matches_iff check_18b160e79133_15 e cs
example : tests check_18b160e79133_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第六条（节选）　鼓励企业对内部竞赛进行科学评比评定，对成绩优秀的职工在晋升技能等级、岗位聘任、工资福利、荣誉称号等方面给予优先优待。
政策表述与事项
-/
def check_a2bb8f6914d8_6 : Rule := ⟨"", [.encourage], .none, "企业对内部竞赛进行科学评比评定，对成绩优秀的职工在晋升技能等级、岗位聘任、工资福利、荣誉称号等方面给予优先优待"⟩
theorem rule_a2bb8f6914d8_6 (e : Evidence) (cs : List Claim) :
    review check_a2bb8f6914d8_6 e cs = .matchesText ↔ applies check_a2bb8f6914d8_6 e cs :=
  matches_iff check_a2bb8f6914d8_6 e cs
example : tests check_a2bb8f6914d8_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第八条（节选）　鼓励企业通过名师带徒、技能研修、岗位练兵、技能竞赛、技术交流等形式，开放式培训高技能人才。
政策表述与事项
-/
def check_a2bb8f6914d8_8 : Rule := ⟨"", [.encourage], .none, "企业通过名师带徒、技能研修、岗位练兵、技能竞赛、技术交流等形式，开放式培训高技能人才"⟩
theorem rule_a2bb8f6914d8_8 (e : Evidence) (cs : List Claim) :
    review check_a2bb8f6914d8_8 e cs = .matchesText ↔ applies check_a2bb8f6914d8_8 e cs :=
  matches_iff check_a2bb8f6914d8_8 e cs
example : tests check_a2bb8f6914d8_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第五十二条（节选）　鼓励经营主体建立健全内部信用管理制度，防范信用风险。
政策表述与事项
-/
def check_3fa898fd068d_52 : Rule := ⟨"", [.encourage], .none, "经营主体建立健全内部信用管理制度，防范信用风险"⟩
theorem rule_3fa898fd068d_52 (e : Evidence) (cs : List Claim) :
    review check_3fa898fd068d_52 e cs = .matchesText ↔ applies check_3fa898fd068d_52 e cs :=
  matches_iff check_3fa898fd068d_52 e cs
example : tests check_3fa898fd068d_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第六条（节选）　鼓励高等院校、科研机构、各类行业协会和社会服务机构发挥自身优势，推动企业技术创新。
政策表述与事项
-/
def check_7f143edc13b5_6 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构、各类行业协会和社会服务机构发挥自身优势，推动企业技术创新"⟩
theorem rule_7f143edc13b5_6 (e : Evidence) (cs : List Claim) :
    review check_7f143edc13b5_6 e cs = .matchesText ↔ applies check_7f143edc13b5_6 e cs :=
  matches_iff check_7f143edc13b5_6 e cs
example : tests check_7f143edc13b5_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第十六条（节选）　鼓励企业运用知识产权参与市场竞争，培育产业链关键环节知识产权协同运用能力，搭建知识产权运营公共服务平台，推动企业专利权质押融资，促进知识产权运用。
政策表述与事项
-/
def check_7f143edc13b5_16 : Rule := ⟨"", [.encourage], .none, "企业运用知识产权参与市场竞争，培育产业链关键环节知识产权协同运用能力，搭建知识产权运营公共服务平台，推动企业专利权质押融资，促进知识产权运用"⟩
theorem rule_7f143edc13b5_16 (e : Evidence) (cs : List Claim) :
    review check_7f143edc13b5_16 e cs = .matchesText ↔ applies check_7f143edc13b5_16 e cs :=
  matches_iff check_7f143edc13b5_16 e cs
example : tests check_7f143edc13b5_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第二十二条（节选）　鼓励研究开发机构、高等院校和企业、行业协会、学术团体对新技术、新工艺、新材料、新产品依法及时制定或参与制定国际标准、国家标准、行业标准和地方标准，推动先进适用技术推广和应用。
政策表述与事项
-/
def check_71bf86719977_22 : Rule := ⟨"", [.encourage], .none, "研究开发机构、高等院校和企业、行业协会、学术团体对新技术、新工艺、新材料、新产品依法及时制定或参与制定国际标准、国家标准、行业标准和地方标准，推动先进适用技术推广和应用"⟩
theorem rule_71bf86719977_22 (e : Evidence) (cs : List Claim) :
    review check_71bf86719977_22 e cs = .matchesText ↔ applies check_71bf86719977_22 e cs :=
  matches_iff check_71bf86719977_22 e cs
example : tests check_71bf86719977_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第三十九条（节选）　支持国有及国有控股企业收购境内外创新资源，将研发投入、重大科研项目、对企业效益产生较大影响的科技成果转化等指标列入企业负责人经营业绩考核范围。
政策表述与事项
-/
def check_71bf86719977_39 : Rule := ⟨"", [.support], .none, "国有及国有控股企业收购境内外创新资源，将研发投入、重大科研项目、对企业效益产生较大影响的科技成果转化等指标列入企业负责人经营业绩考核范围"⟩
theorem rule_71bf86719977_39 (e : Evidence) (cs : List Claim) :
    review check_71bf86719977_39 e cs = .matchesText ↔ applies check_71bf86719977_39 e cs :=
  matches_iff check_71bf86719977_39 e cs
example : tests check_71bf86719977_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第十六条（节选）　鼓励和支持先进制造业企业利用资金、品牌、技术、资源、市场等优势，跨地区、跨行业开展产业链合作，合理有序跨境布局产业链供应链。
政策表述与事项
-/
def check_094226f769fc_16 : Rule := ⟨"", [.encourage, .support], .none, "先进制造业企业利用资金、品牌、技术、资源、市场等优势，跨地区、跨行业开展产业链合作，合理有序跨境布局产业链供应链"⟩
theorem rule_094226f769fc_16 (e : Evidence) (cs : List Claim) :
    review check_094226f769fc_16 e cs = .matchesText ↔ applies check_094226f769fc_16 e cs :=
  matches_iff check_094226f769fc_16 e cs
example : tests check_094226f769fc_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第三十四条（节选）　鼓励和支持企业实施绿色化改造，推进产品结构、用能结构、原料结构优化调整和工艺流程再造，提升减排治污能力和清洁生产水平。
政策表述与事项
-/
def check_094226f769fc_34 : Rule := ⟨"", [.encourage, .support], .none, "企业实施绿色化改造，推进产品结构、用能结构、原料结构优化调整和工艺流程再造，提升减排治污能力和清洁生产水平"⟩
theorem rule_094226f769fc_34 (e : Evidence) (cs : List Claim) :
    review check_094226f769fc_34 e cs = .matchesText ↔ applies check_094226f769fc_34 e cs :=
  matches_iff check_094226f769fc_34 e cs
example : tests check_094226f769fc_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第四十八条（节选）　鼓励和引导社会资本本着自愿原则，依法依规设立私募股权投资基金，围绕先进制造业发展开展投资。
政策表述与事项
-/
def check_094226f769fc_48 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本本着自愿原则，依法依规设立私募股权投资基金，围绕先进制造业发展开展投资"⟩
theorem rule_094226f769fc_48 (e : Evidence) (cs : List Claim) :
    review check_094226f769fc_48 e cs = .matchesText ↔ applies check_094226f769fc_48 e cs :=
  matches_iff check_094226f769fc_48 e cs
example : tests check_094226f769fc_48 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第二十五条（节选）　鼓励全民健身活动站点、体育俱乐部等城乡社区体育社会组织，组织居民开展全民健身活动。
政策表述与事项
-/
def check_0ddd2fef7141_25 : Rule := ⟨"", [.encourage], .none, "全民健身活动站点、体育俱乐部等城乡社区体育社会组织，组织居民开展全民健身活动"⟩
theorem rule_0ddd2fef7141_25 (e : Evidence) (cs : List Claim) :
    review check_0ddd2fef7141_25 e cs = .matchesText ↔ applies check_0ddd2fef7141_25 e cs :=
  matches_iff check_0ddd2fef7141_25 e cs
example : tests check_0ddd2fef7141_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第二十八条（节选）　鼓励和引导大型全民健身活动承办者在活动举办前向活动所在地体育主管部门备案。
政策表述与事项
-/
def check_0ddd2fef7141_28 : Rule := ⟨"", [.encourage, .guide], .none, "大型全民健身活动承办者在活动举办前向活动所在地体育主管部门备案"⟩
theorem rule_0ddd2fef7141_28 (e : Evidence) (cs : List Claim) :
    review check_0ddd2fef7141_28 e cs = .matchesText ↔ applies check_0ddd2fef7141_28 e cs :=
  matches_iff check_0ddd2fef7141_28 e cs
example : tests check_0ddd2fef7141_28 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第二十六条（节选）　鼓励、支持社会资本通过整体租赁、委托管理等方式，建设、运营、管理政府投资兴办的养老机构。
政策表述与事项
-/
def check_12d8829bab6e_26 : Rule := ⟨"", [.encourage, .support], .none, "社会资本通过整体租赁、委托管理等方式，建设、运营、管理政府投资兴办的养老机构"⟩
theorem rule_12d8829bab6e_26 (e : Evidence) (cs : List Claim) :
    review check_12d8829bab6e_26 e cs = .matchesText ↔ applies check_12d8829bab6e_26 e cs :=
  matches_iff check_12d8829bab6e_26 e cs
example : tests check_12d8829bab6e_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第四十六条（节选）　鼓励利用职业院校、社区教育学校、成人学校、乡村(社区)综合文化站等场所，设立老年学校(学习点)，开展适合老年人的教育活动，推进社区老年教育发展。
政策表述与事项
-/
def check_12d8829bab6e_46 : Rule := ⟨"", [.encourage], .none, "利用职业院校、社区教育学校、成人学校、乡村(社区)综合文化站等场所，设立老年学校(学习点)，开展适合老年人的教育活动，推进社区老年教育发展"⟩
theorem rule_12d8829bab6e_46 (e : Evidence) (cs : List Claim) :
    review check_12d8829bab6e_46 e cs = .matchesText ↔ applies check_12d8829bab6e_46 e cs :=
  matches_iff check_12d8829bab6e_46 e cs
example : tests check_12d8829bab6e_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第四十八条（节选）　鼓励有条件的村集体经济组织或者村民委员会将经营收入和土地流转、集体经营性建设用地出租出让等集体经济收益，按照一定比例用于满足本村老年人的养老服务需求。
政策表述与资格
-/
def check_12d8829bab6e_48 : Rule := ⟨"", [.encourage], .qualification "有条件的", "村集体经济组织或者村民委员会将经营收入和土地流转、集体经营性建设用地出租出让等集体经济收益，按照一定比例用于满足本村老年人的养老服务需求"⟩
theorem rule_12d8829bab6e_48 (e : Evidence) (cs : List Claim) :
    review check_12d8829bab6e_48 e cs = .matchesText ↔ applies check_12d8829bab6e_48 e cs :=
  matches_iff check_12d8829bab6e_48 e cs
example : tests check_12d8829bab6e_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第八条（节选）　县级以上人民政府引导和鼓励农民以土地承包经营权入股方式设立农民合作社。
政策表述与事项
-/
def check_93c79d4d222c_8 : Rule := ⟨"县级以上人民政府", [.guide, .encourage], .none, "农民以土地承包经营权入股方式设立农民合作社"⟩
theorem rule_93c79d4d222c_8 (e : Evidence) (cs : List Claim) :
    review check_93c79d4d222c_8 e cs = .matchesText ↔ applies check_93c79d4d222c_8 e cs :=
  matches_iff check_93c79d4d222c_8 e cs
example : tests check_93c79d4d222c_8 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第五十一条（节选）　鼓励医疗责任保险承保机构开发多样化的医疗责任保险产品，并按照保本微利的原则，科学合理厘定医疗责任保险费率。
政策表述与事项
-/
def check_fe38963de0b1_51 : Rule := ⟨"", [.encourage], .none, "医疗责任保险承保机构开发多样化的医疗责任保险产品，并按照保本微利的原则，科学合理厘定医疗责任保险费率"⟩
theorem rule_fe38963de0b1_51 (e : Evidence) (cs : List Claim) :
    review check_fe38963de0b1_51 e cs = .matchesText ↔ applies check_fe38963de0b1_51 e cs :=
  matches_iff check_fe38963de0b1_51 e cs
example : tests check_fe38963de0b1_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第三十六条（节选）　鼓励沿海地区进行海水淡化和海水直接利用，推行海水淡化水纳入城乡水资源的统一配置，提高海水的资源化利用率。
政策表述与事项
-/
def check_7403c2f65118_36 : Rule := ⟨"", [.encourage], .none, "沿海地区进行海水淡化和海水直接利用，推行海水淡化水纳入城乡水资源的统一配置，提高海水的资源化利用率"⟩
theorem rule_7403c2f65118_36 (e : Evidence) (cs : List Claim) :
    review check_7403c2f65118_36 e cs = .matchesText ↔ applies check_7403c2f65118_36 e cs :=
  matches_iff check_7403c2f65118_36 e cs
example : tests check_7403c2f65118_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第三十九条（节选）　鼓励、引导建设一批分拣技术先进、环境保护处理设施完备、劳动保护措施健全的再生资源回收分拣集聚区。
政策表述与事项
-/
def check_7403c2f65118_39 : Rule := ⟨"", [.encourage, .guide], .none, "建设一批分拣技术先进、环境保护处理设施完备、劳动保护措施健全的再生资源回收分拣集聚区"⟩
theorem rule_7403c2f65118_39 (e : Evidence) (cs : List Claim) :
    review check_7403c2f65118_39 e cs = .matchesText ↔ applies check_7403c2f65118_39 e cs :=
  matches_iff check_7403c2f65118_39 e cs
example : tests check_7403c2f65118_39 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第四十条（节选）　支持符合国家再制造相关标准的企业，开展机动车零部件、机床、办公设备及工程、矿山、农用机械等产品的再制造和轮胎翻新。
政策表述与事项
-/
def check_7403c2f65118_40 : Rule := ⟨"", [.support], .none, "符合国家再制造相关标准的企业，开展机动车零部件、机床、办公设备及工程、矿山、农用机械等产品的再制造和轮胎翻新"⟩
theorem rule_7403c2f65118_40 (e : Evidence) (cs : List Claim) :
    review check_7403c2f65118_40 e cs = .matchesText ↔ applies check_7403c2f65118_40 e cs :=
  matches_iff check_7403c2f65118_40 e cs
example : tests check_7403c2f65118_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第十九条（节选）　鼓励和支持哲学社会科学机构加强哲学社会科学话语体系建设，增加高质量话语供给，形成易于理解和接受的新概念、新范畴、新表述。
政策表述与事项
-/
def check_c6ceb3512dff_19 : Rule := ⟨"", [.encourage, .support], .none, "哲学社会科学机构加强哲学社会科学话语体系建设，增加高质量话语供给，形成易于理解和接受的新概念、新范畴、新表述"⟩
theorem rule_c6ceb3512dff_19 (e : Evidence) (cs : List Claim) :
    review check_c6ceb3512dff_19 e cs = .matchesText ↔ applies check_c6ceb3512dff_19 e cs :=
  matches_iff check_c6ceb3512dff_19 e cs
example : tests check_c6ceb3512dff_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第二十八条（节选）　鼓励和支持哲学社会科学机构加强数智化建设，推动大数据、云计算、人工智能等现代信息技术在哲学社会科学领域的应用，提升管理服务水平，促进信息开放共享。
政策表述与事项
-/
def check_c6ceb3512dff_28 : Rule := ⟨"", [.encourage, .support], .none, "哲学社会科学机构加强数智化建设，推动大数据、云计算、人工智能等现代信息技术在哲学社会科学领域的应用，提升管理服务水平，促进信息开放共享"⟩
theorem rule_c6ceb3512dff_28 (e : Evidence) (cs : List Claim) :
    review check_c6ceb3512dff_28 e cs = .matchesText ↔ applies check_c6ceb3512dff_28 e cs :=
  matches_iff check_c6ceb3512dff_28 e cs
example : tests check_c6ceb3512dff_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第五十三条（节选）　鼓励从事利用危险废物经营活动的单位承接转移到本省的有利用价值的危险废物，探索建立危险废物跨区域转移处置生态环境补偿机制。
政策表述与事项
-/
def check_9283ed4b6456_53 : Rule := ⟨"", [.encourage], .none, "从事利用危险废物经营活动的单位承接转移到本省的有利用价值的危险废物，探索建立危险废物跨区域转移处置生态环境补偿机制"⟩
theorem rule_9283ed4b6456_53 (e : Evidence) (cs : List Claim) :
    review check_9283ed4b6456_53 e cs = .matchesText ↔ applies check_9283ed4b6456_53 e cs :=
  matches_iff check_9283ed4b6456_53 e cs
example : tests check_9283ed4b6456_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第二十八条（节选）　鼓励专用铁路兼营公共旅客、公共货物运输业务，提倡铁路专用线与有关单位协议共用。
政策表述与事项
-/
def check_7f664a7cd69b_28 : Rule := ⟨"", [.encourage], .none, "专用铁路兼营公共旅客、公共货物运输业务，提倡铁路专用线与有关单位协议共用"⟩
theorem rule_7f664a7cd69b_28 (e : Evidence) (cs : List Claim) :
    review check_7f664a7cd69b_28 e cs = .matchesText ↔ applies check_7f664a7cd69b_28 e cs :=
  matches_iff check_7f664a7cd69b_28 e cs
example : tests check_7f664a7cd69b_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第四十七条（节选）　鼓励通过手机应用程序、微信、微博、短信等平台普及生活垃圾分类法律法规和科学知识，增强社会公众的生活垃圾源头减量、分类意识。
政策表述与事项
-/
def check_8b9a2175b1ed_47 : Rule := ⟨"", [.encourage], .none, "通过手机应用程序、微信、微博、短信等平台普及生活垃圾分类法律法规和科学知识，增强社会公众的生活垃圾源头减量、分类意识"⟩
theorem rule_8b9a2175b1ed_47 (e : Evidence) (cs : List Claim) :
    review check_8b9a2175b1ed_47 e cs = .matchesText ↔ applies check_8b9a2175b1ed_47 e cs :=
  matches_iff check_8b9a2175b1ed_47 e cs
example : tests check_8b9a2175b1ed_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第五十条（节选）　鼓励环境卫生、物业服务、家政服务、快递物流、再生资源回收、商业零售、旅游、餐饮烹饪、旅馆等行业协会、商会，通过制定行业自律规范、开展行业培训等方式，共同推进生活垃圾分类工作。
政策表述与事项
-/
def check_8b9a2175b1ed_50 : Rule := ⟨"", [.encourage], .none, "环境卫生、物业服务、家政服务、快递物流、再生资源回收、商业零售、旅游、餐饮烹饪、旅馆等行业协会、商会，通过制定行业自律规范、开展行业培训等方式，共同推进生活垃圾分类工作"⟩
theorem rule_8b9a2175b1ed_50 (e : Evidence) (cs : List Claim) :
    review check_8b9a2175b1ed_50 e cs = .matchesText ↔ applies check_8b9a2175b1ed_50 e cs :=
  matches_iff check_8b9a2175b1ed_50 e cs
example : tests check_8b9a2175b1ed_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第三十条（节选）　鼓励和引导当事人优先选择成本较低、对抗性较弱、有利于修复关系的非诉讼方式解决纠纷。
政策表述与事项
-/
def check_e8c1c5396bf2_30 : Rule := ⟨"", [.encourage, .guide], .none, "当事人优先选择成本较低、对抗性较弱、有利于修复关系的非诉讼方式解决纠纷"⟩
theorem rule_e8c1c5396bf2_30 (e : Evidence) (cs : List Claim) :
    review check_e8c1c5396bf2_30 e cs = .matchesText ↔ applies check_e8c1c5396bf2_30 e cs :=
  matches_iff check_e8c1c5396bf2_30 e cs
example : tests check_e8c1c5396bf2_30 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第三十五条（节选）　鼓励利用博物馆、图书馆、文化馆（站）、非物质文化遗产展示馆、传习所等公共文化服务设施，开展大运河非物质文化遗产宣传展示活动。
政策表述与事项
-/
def check_c9a2d7f9d701_35 : Rule := ⟨"", [.encourage], .none, "利用博物馆、图书馆、文化馆（站）、非物质文化遗产展示馆、传习所等公共文化服务设施，开展大运河非物质文化遗产宣传展示活动"⟩
theorem rule_c9a2d7f9d701_35 (e : Evidence) (cs : List Claim) :
    review check_c9a2d7f9d701_35 e cs = .matchesText ↔ applies check_c9a2d7f9d701_35 e cs :=
  matches_iff check_c9a2d7f9d701_35 e cs
example : tests check_c9a2d7f9d701_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第四十四条（节选）　鼓励建设集文物陈列、非物质文化遗产展示、科普教育、文化宣传等功能于一体的大运河文化遗产博物馆（展示馆），提升大运河文化整体展示水平。
政策表述与事项
-/
def check_c9a2d7f9d701_44 : Rule := ⟨"", [.encourage], .none, "建设集文物陈列、非物质文化遗产展示、科普教育、文化宣传等功能于一体的大运河文化遗产博物馆（展示馆），提升大运河文化整体展示水平"⟩
theorem rule_c9a2d7f9d701_44 (e : Evidence) (cs : List Claim) :
    review check_c9a2d7f9d701_44 e cs = .matchesText ↔ applies check_c9a2d7f9d701_44 e cs :=
  matches_iff check_c9a2d7f9d701_44 e cs
example : tests check_c9a2d7f9d701_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第四十六条（节选）　鼓励开展以弘扬大运河文化为主题的文艺创作、文艺演出等宣传展示活动，解读大运河文化遗产历史内涵，提高全社会保护利用大运河文化遗产的意识。
政策表述与事项
-/
def check_c9a2d7f9d701_46 : Rule := ⟨"", [.encourage], .none, "开展以弘扬大运河文化为主题的文艺创作、文艺演出等宣传展示活动，解读大运河文化遗产历史内涵，提高全社会保护利用大运河文化遗产的意识"⟩
theorem rule_c9a2d7f9d701_46 (e : Evidence) (cs : List Claim) :
    review check_c9a2d7f9d701_46 e cs = .matchesText ↔ applies check_c9a2d7f9d701_46 e cs :=
  matches_iff check_c9a2d7f9d701_46 e cs
example : tests check_c9a2d7f9d701_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第十二条（节选）　鼓励在社会团体、企业事业单位领导人员中，配备女性成员。
政策表述与事项
-/
def check_efb3addc320f_12 : Rule := ⟨"", [.encourage], .none, "在社会团体、企业事业单位领导人员中，配备女性成员"⟩
theorem rule_efb3addc320f_12 (e : Evidence) (cs : List Claim) :
    review check_efb3addc320f_12 e cs = .matchesText ↔ applies check_efb3addc320f_12 e cs :=
  matches_iff check_efb3addc320f_12 e cs
example : tests check_efb3addc320f_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第四十五条（节选）　鼓励学校邀请学生家长或者监护人代表、成年学生代表、人大代表、政协委员、新闻媒体代表等参与学校安全管理，对学校安全工作进行监督。
政策表述与事项
-/
def check_e731cc5329d4_45 : Rule := ⟨"", [.encourage], .none, "学校邀请学生家长或者监护人代表、成年学生代表、人大代表、政协委员、新闻媒体代表等参与学校安全管理，对学校安全工作进行监督"⟩
theorem rule_e731cc5329d4_45 (e : Evidence) (cs : List Claim) :
    review check_e731cc5329d4_45 e cs = .matchesText ↔ applies check_e731cc5329d4_45 e cs :=
  matches_iff check_e731cc5329d4_45 e cs
example : tests check_e731cc5329d4_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第五十二条（节选）　鼓励幼儿园、中小学校与社区、学生监护人合作，建立学校安全志愿者队伍，在上下学时段维护学校及其周边秩序。
政策表述与事项
-/
def check_e731cc5329d4_52 : Rule := ⟨"", [.encourage], .none, "幼儿园、中小学校与社区、学生监护人合作，建立学校安全志愿者队伍，在上下学时段维护学校及其周边秩序"⟩
theorem rule_e731cc5329d4_52 (e : Evidence) (cs : List Claim) :
    review check_e731cc5329d4_52 e cs = .matchesText ↔ applies check_e731cc5329d4_52 e cs :=
  matches_iff check_e731cc5329d4_52 e cs
example : tests check_e731cc5329d4_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第十条（节选）　鼓励生产经营单位加强智能化建设，运用数字化技术开展安全风险管控、生产安全事故隐患排查治理、重大危险源监控等工作，在危险作业场所、危险工序和环节使用智能装备替代人工作业，降低安全风险。
政策表述与事项
-/
def check_16c5d607e5bb_10 : Rule := ⟨"", [.encourage], .none, "生产经营单位加强智能化建设，运用数字化技术开展安全风险管控、生产安全事故隐患排查治理、重大危险源监控等工作，在危险作业场所、危险工序和环节使用智能装备替代人工作业，降低安全风险"⟩
theorem rule_16c5d607e5bb_10 (e : Evidence) (cs : List Claim) :
    review check_16c5d607e5bb_10 e cs = .matchesText ↔ applies check_16c5d607e5bb_10 e cs :=
  matches_iff check_16c5d607e5bb_10 e cs
example : tests check_16c5d607e5bb_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第五十四条（节选）　鼓励企事业单位、社会团体和个人向义务教育特别是农村地区、民族地区和边远贫困地区的义务教育捐赠，或者资助经济困难家庭、残疾人家庭的适龄儿童、少年完成义务教育。
政策表述与事项
-/
def check_f9114d1f9da8_54 : Rule := ⟨"", [.encourage], .none, "企事业单位、社会团体和个人向义务教育特别是农村地区、民族地区和边远贫困地区的义务教育捐赠，或者资助经济困难家庭、残疾人家庭的适龄儿童、少年完成义务教育"⟩
theorem rule_f9114d1f9da8_54 (e : Evidence) (cs : List Claim) :
    review check_f9114d1f9da8_54 e cs = .matchesText ↔ applies check_f9114d1f9da8_54 e cs :=
  matches_iff check_f9114d1f9da8_54 e cs
example : tests check_f9114d1f9da8_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第三十七条（节选）　支持县级以上各级工会与税务部门合作，按照有关规定做好工会经费收缴工作。
政策表述与事项
-/
def check_a3679e52960b_37 : Rule := ⟨"", [.support], .none, "县级以上各级工会与税务部门合作，按照有关规定做好工会经费收缴工作"⟩
theorem rule_a3679e52960b_37 (e : Evidence) (cs : List Claim) :
    review check_a3679e52960b_37 e cs = .matchesText ↔ applies check_a3679e52960b_37 e cs :=
  matches_iff check_a3679e52960b_37 e cs
example : tests check_a3679e52960b_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文节选
第二十四条（节选）　鼓励社会力量在自治县依法办学，发展民办教育；
政策表述与事项
-/
def check_5756c71ddf44_24 : Rule := ⟨"", [.encourage], .none, "社会力量在自治县依法办学，发展民办教育"⟩
theorem rule_5756c71ddf44_24 (e : Evidence) (cs : List Claim) :
    review check_5756c71ddf44_24 e cs = .matchesText ↔ applies check_5756c71ddf44_24 e cs :=
  matches_iff check_5756c71ddf44_24 e cs
example : tests check_5756c71ddf44_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文节选
第三十一条（节选）　鼓励和支持各类人才到自治县发展、创业，为其提供优惠便利的工作和生活条件，对其家属和子女在就业、就学等方面给予照顾；
政策表述与事项
-/
def check_5756c71ddf44_31 : Rule := ⟨"", [.encourage, .support], .none, "各类人才到自治县发展、创业，为其提供优惠便利的工作和生活条件，对其家属和子女在就业、就学等方面给予照顾"⟩
theorem rule_5756c71ddf44_31 (e : Evidence) (cs : List Claim) :
    review check_5756c71ddf44_31 e cs = .matchesText ↔ applies check_5756c71ddf44_31 e cs :=
  matches_iff check_5756c71ddf44_31 e cs
example : tests check_5756c71ddf44_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第七条（节选）　鼓励研究节水技术，推广节水工艺、设备和产品，发展节水型工业、农业和服务业，建立节水型社会。
政策表述与事项
-/
def check_68cbbe0d7045_7 : Rule := ⟨"", [.encourage], .none, "研究节水技术，推广节水工艺、设备和产品，发展节水型工业、农业和服务业，建立节水型社会"⟩
theorem rule_68cbbe0d7045_7 (e : Evidence) (cs : List Claim) :
    review check_68cbbe0d7045_7 e cs = .matchesText ↔ applies check_68cbbe0d7045_7 e cs :=
  matches_iff check_68cbbe0d7045_7 e cs
example : tests check_68cbbe0d7045_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第十七条（节选）　鼓励和引导商业保险机构开发长期护理保险，为居家老年人提供长期护理保障。
政策表述与事项
-/
def check_4a5cec0e75f6_17 : Rule := ⟨"", [.encourage, .guide], .none, "商业保险机构开发长期护理保险，为居家老年人提供长期护理保障"⟩
theorem rule_4a5cec0e75f6_17 (e : Evidence) (cs : List Claim) :
    review check_4a5cec0e75f6_17 e cs = .matchesText ↔ applies check_4a5cec0e75f6_17 e cs :=
  matches_iff check_4a5cec0e75f6_17 e cs
example : tests check_4a5cec0e75f6_17 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第二十条（节选）　鼓励养老服务机构利用自身资源优势，为周边的老年人提供居家养老服务。
政策表述与事项
-/
def check_4a5cec0e75f6_20 : Rule := ⟨"", [.encourage], .none, "养老服务机构利用自身资源优势，为周边的老年人提供居家养老服务"⟩
theorem rule_4a5cec0e75f6_20 (e : Evidence) (cs : List Claim) :
    review check_4a5cec0e75f6_20 e cs = .matchesText ↔ applies check_4a5cec0e75f6_20 e cs :=
  matches_iff check_4a5cec0e75f6_20 e cs
example : tests check_4a5cec0e75f6_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第二十九条（节选）　鼓励有条件的单位设立专业志愿服务组织，自行招募和管理专业志愿者，进行专业培训，组织开展活动，确保志愿服务活动项目化、专业化、常态化。
政策表述与资格
-/
def check_7e0768fe959d_29 : Rule := ⟨"", [.encourage], .qualification "有条件的", "单位设立专业志愿服务组织，自行招募和管理专业志愿者，进行专业培训，组织开展活动，确保志愿服务活动项目化、专业化、常态化"⟩
theorem rule_7e0768fe959d_29 (e : Evidence) (cs : List Claim) :
    review check_7e0768fe959d_29 e cs = .matchesText ↔ applies check_7e0768fe959d_29 e cs :=
  matches_iff check_7e0768fe959d_29 e cs
example : tests check_7e0768fe959d_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第二十二条（节选）　鼓励和支持单位、个人开展扶贫、济困、扶老、救孤、恤病、助残、优抚等慈善公益活动，依法保障慈善活动当事人的合法权益。
政策表述与事项
-/
def check_011995cd4a72_22 : Rule := ⟨"", [.encourage, .support], .none, "单位、个人开展扶贫、济困、扶老、救孤、恤病、助残、优抚等慈善公益活动，依法保障慈善活动当事人的合法权益"⟩
theorem rule_011995cd4a72_22 (e : Evidence) (cs : List Claim) :
    review check_011995cd4a72_22 e cs = .matchesText ↔ applies check_011995cd4a72_22 e cs :=
  matches_iff check_011995cd4a72_22 e cs
example : tests check_011995cd4a72_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第二十四条（节选）　鼓励和支持公民为需要救助的人员拨打紧急救助电话，并提供必要帮助。
政策表述与事项
-/
def check_011995cd4a72_24 : Rule := ⟨"", [.encourage, .support], .none, "公民为需要救助的人员拨打紧急救助电话，并提供必要帮助"⟩
theorem rule_011995cd4a72_24 (e : Evidence) (cs : List Claim) :
    review check_011995cd4a72_24 e cs = .matchesText ↔ applies check_011995cd4a72_24 e cs :=
  matches_iff check_011995cd4a72_24 e cs
example : tests check_011995cd4a72_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第二十五条（节选）　倡导和鼓励单位、个人开展中华优秀传统文化、革命文化、社会主义先进文化传播和科学普及活动。
政策表述与事项
-/
def check_011995cd4a72_25 : Rule := ⟨"", [.advocate, .encourage], .none, "单位、个人开展中华优秀传统文化、革命文化、社会主义先进文化传播和科学普及活动"⟩
theorem rule_011995cd4a72_25 (e : Evidence) (cs : List Claim) :
    review check_011995cd4a72_25 e cs = .matchesText ↔ applies check_011995cd4a72_25 e cs :=
  matches_iff check_011995cd4a72_25 e cs
example : tests check_011995cd4a72_25 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第六条（节选）　鼓励各类经营主体参与新能源开发利用，依法保护新能源开发利用者的合法权益。
政策表述与事项
-/
def check_d5f07b27a876_6 : Rule := ⟨"", [.encourage], .none, "各类经营主体参与新能源开发利用，依法保护新能源开发利用者的合法权益"⟩
theorem rule_d5f07b27a876_6 (e : Evidence) (cs : List Claim) :
    review check_d5f07b27a876_6 e cs = .matchesText ↔ applies check_d5f07b27a876_6 e cs :=
  matches_iff check_d5f07b27a876_6 e cs
example : tests check_d5f07b27a876_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第二十条（节选）　鼓励采用清洁环保的先进发电技术处理城乡生活垃圾，实现垃圾减量化、资源化、无害化。
政策表述与事项
-/
def check_d5f07b27a876_20 : Rule := ⟨"", [.encourage], .none, "采用清洁环保的先进发电技术处理城乡生活垃圾，实现垃圾减量化、资源化、无害化"⟩
theorem rule_d5f07b27a876_20 (e : Evidence) (cs : List Claim) :
    review check_d5f07b27a876_20 e cs = .matchesText ↔ applies check_d5f07b27a876_20 e cs :=
  matches_iff check_d5f07b27a876_20 e cs
example : tests check_d5f07b27a876_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第二十三条（节选）　鼓励核能安全综合利用，有序推进核电站建设，优化能源结构，提高能源供给能力。
政策表述与事项
-/
def check_d5f07b27a876_23 : Rule := ⟨"", [.encourage], .none, "核能安全综合利用，有序推进核电站建设，优化能源结构，提高能源供给能力"⟩
theorem rule_d5f07b27a876_23 (e : Evidence) (cs : List Claim) :
    review check_d5f07b27a876_23 e cs = .matchesText ↔ applies check_d5f07b27a876_23 e cs :=
  matches_iff check_d5f07b27a876_23 e cs
example : tests check_d5f07b27a876_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第二十六条（节选）　鼓励企业、科研机构、高等学校等开展新型储能技术研发，提升新型储能领域创新能力。
政策表述与事项
-/
def check_d5f07b27a876_26 : Rule := ⟨"", [.encourage], .none, "企业、科研机构、高等学校等开展新型储能技术研发，提升新型储能领域创新能力"⟩
theorem rule_d5f07b27a876_26 (e : Evidence) (cs : List Claim) :
    review check_d5f07b27a876_26 e cs = .matchesText ↔ applies check_d5f07b27a876_26 e cs :=
  matches_iff check_d5f07b27a876_26 e cs
example : tests check_d5f07b27a876_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第二十八条（节选）　鼓励油气、煤炭等传统能源企业依法依规利用自有矿权、土地等资源，加强太阳能、风能、地热能等新能源开发利用，推进新能源与传统能源融合发展，推动生产用能替代。
政策表述与事项
-/
def check_d5f07b27a876_28 : Rule := ⟨"", [.encourage], .none, "油气、煤炭等传统能源企业依法依规利用自有矿权、土地等资源，加强太阳能、风能、地热能等新能源开发利用，推进新能源与传统能源融合发展，推动生产用能替代"⟩
theorem rule_d5f07b27a876_28 (e : Evidence) (cs : List Claim) :
    review check_d5f07b27a876_28 e cs = .matchesText ↔ applies check_d5f07b27a876_28 e cs :=
  matches_iff check_d5f07b27a876_28 e cs
example : tests check_d5f07b27a876_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45e287c171db
原文节选
第三十六条（节选）　鼓励新型储能企业参与电力市场交易，以市场化方式形成价格。
政策表述与事项
-/
def check_d5f07b27a876_36 : Rule := ⟨"", [.encourage], .none, "新型储能企业参与电力市场交易，以市场化方式形成价格"⟩
theorem rule_d5f07b27a876_36 (e : Evidence) (cs : List Claim) :
    review check_d5f07b27a876_36 e cs = .matchesText ↔ applies check_d5f07b27a876_36 e cs :=
  matches_iff check_d5f07b27a876_36 e cs
example : tests check_d5f07b27a876_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第十二条（节选）　支持有条件的旅游企业开展互联网金融探索，拓宽移动支付在旅游业的应用。
政策表述与资格
-/
def check_a2d6edecef1c_12 : Rule := ⟨"", [.support], .qualification "有条件的", "旅游企业开展互联网金融探索，拓宽移动支付在旅游业的应用"⟩
theorem rule_a2d6edecef1c_12 (e : Evidence) (cs : List Claim) :
    review check_a2d6edecef1c_12 e cs = .matchesText ↔ applies check_a2d6edecef1c_12 e cs :=
  matches_iff check_a2d6edecef1c_12 e cs
example : tests check_a2d6edecef1c_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第十一条（节选）　鼓励工程机械安装精准定位系统和实时排放监控装置，并与生态环境主管部门联网。
政策表述与事项
-/
def check_a72f1bb9e6b2_11 : Rule := ⟨"", [.encourage], .none, "工程机械安装精准定位系统和实时排放监控装置，并与生态环境主管部门联网"⟩
theorem rule_a72f1bb9e6b2_11 (e : Evidence) (cs : List Claim) :
    review check_a72f1bb9e6b2_11 e cs = .matchesText ↔ applies check_a72f1bb9e6b2_11 e cs :=
  matches_iff check_a72f1bb9e6b2_11 e cs
example : tests check_a72f1bb9e6b2_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第十四条（节选）　鼓励和支持生产企业和科研单位积极研发节能、减排新技术，生产节能环保型、新能源或者符合国家标准的低排放机动车和非道路移动机械。
政策表述与事项
-/
def check_a72f1bb9e6b2_14 : Rule := ⟨"", [.encourage, .support], .none, "生产企业和科研单位积极研发节能、减排新技术，生产节能环保型、新能源或者符合国家标准的低排放机动车和非道路移动机械"⟩
theorem rule_a72f1bb9e6b2_14 (e : Evidence) (cs : List Claim) :
    review check_a72f1bb9e6b2_14 e cs = .matchesText ↔ applies check_a72f1bb9e6b2_14 e cs :=
  matches_iff check_a72f1bb9e6b2_14 e cs
example : tests check_a72f1bb9e6b2_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第五条（节选）　鼓励和支持档案科学研究和技术创新，促进科技成果和先进技术在档案收集、整理、保护、利用、信息化建设等方面的转化和应用，推动档案科技进步，提升档案工作信息化、智能化水平。
政策表述与事项
-/
def check_eba6ccc7c2d7_5 : Rule := ⟨"", [.encourage, .support], .none, "档案科学研究和技术创新，促进科技成果和先进技术在档案收集、整理、保护、利用、信息化建设等方面的转化和应用，推动档案科技进步，提升档案工作信息化、智能化水平"⟩
theorem rule_eba6ccc7c2d7_5 (e : Evidence) (cs : List Claim) :
    review check_eba6ccc7c2d7_5 e cs = .matchesText ↔ applies check_eba6ccc7c2d7_5 e cs :=
  matches_iff check_eba6ccc7c2d7_5 e cs
example : tests check_eba6ccc7c2d7_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第七条（节选）　鼓励和支持参与国际档案专业组织和友好交流活动，加强档案领域国际合作。
政策表述与事项
-/
def check_eba6ccc7c2d7_7 : Rule := ⟨"", [.encourage, .support], .none, "参与国际档案专业组织和友好交流活动，加强档案领域国际合作"⟩
theorem rule_eba6ccc7c2d7_7 (e : Evidence) (cs : List Claim) :
    review check_eba6ccc7c2d7_7 e cs = .matchesText ↔ applies check_eba6ccc7c2d7_7 e cs :=
  matches_iff check_eba6ccc7c2d7_7 e cs
example : tests check_eba6ccc7c2d7_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第十三条（节选）　鼓励和支持有条件的村通过编写村史村志、陈列展示等方式，加强档案信息资源的开发利用。
政策表述与资格
-/
def check_eba6ccc7c2d7_13 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "村通过编写村史村志、陈列展示等方式，加强档案信息资源的开发利用"⟩
theorem rule_eba6ccc7c2d7_13 (e : Evidence) (cs : List Claim) :
    review check_eba6ccc7c2d7_13 e cs = .matchesText ↔ applies check_eba6ccc7c2d7_13 e cs :=
  matches_iff check_eba6ccc7c2d7_13 e cs
example : tests check_eba6ccc7c2d7_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第三十八条（节选）　鼓励和支持档案馆整合民生档案资源，建设民生档案跨馆共享服务平台，加强跨区域、跨层级民生档案利用合作，便利民生档案查询利用。
政策表述与事项
-/
def check_eba6ccc7c2d7_38 : Rule := ⟨"", [.encourage, .support], .none, "档案馆整合民生档案资源，建设民生档案跨馆共享服务平台，加强跨区域、跨层级民生档案利用合作，便利民生档案查询利用"⟩
theorem rule_eba6ccc7c2d7_38 (e : Evidence) (cs : List Claim) :
    review check_eba6ccc7c2d7_38 e cs = .matchesText ↔ applies check_eba6ccc7c2d7_38 e cs :=
  matches_iff check_eba6ccc7c2d7_38 e cs
example : tests check_eba6ccc7c2d7_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第四十二条（节选）　鼓励和支持档案馆适应社会需求，依托档案资源，拓展应用场景。
政策表述与事项
-/
def check_eba6ccc7c2d7_42 : Rule := ⟨"", [.encourage, .support], .none, "档案馆适应社会需求，依托档案资源，拓展应用场景"⟩
theorem rule_eba6ccc7c2d7_42 (e : Evidence) (cs : List Claim) :
    review check_eba6ccc7c2d7_42 e cs = .matchesText ↔ applies check_eba6ccc7c2d7_42 e cs :=
  matches_iff check_eba6ccc7c2d7_42 e cs
example : tests check_eba6ccc7c2d7_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第四十三条（节选）　鼓励和支持档案馆对珍贵特色档案申报档案文献遗产，做好档案文献遗产保护。
政策表述与事项
-/
def check_eba6ccc7c2d7_43 : Rule := ⟨"", [.encourage, .support], .none, "档案馆对珍贵特色档案申报档案文献遗产，做好档案文献遗产保护"⟩
theorem rule_eba6ccc7c2d7_43 (e : Evidence) (cs : List Claim) :
    review check_eba6ccc7c2d7_43 e cs = .matchesText ↔ applies check_eba6ccc7c2d7_43 e cs :=
  matches_iff check_eba6ccc7c2d7_43 e cs
example : tests check_eba6ccc7c2d7_43 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第十八条（节选）　倡导装修人委托具有相应资质的单位对住宅装饰装修工程进行设计、施工和监理，并签订书面装饰装修合同。
政策表述与事项
-/
def check_a922e41480ae_18 : Rule := ⟨"", [.advocate], .none, "装修人委托具有相应资质的单位对住宅装饰装修工程进行设计、施工和监理，并签订书面装饰装修合同"⟩
theorem rule_a922e41480ae_18 (e : Evidence) (cs : List Claim) :
    review check_a922e41480ae_18 e cs = .matchesText ↔ applies check_a922e41480ae_18 e cs :=
  matches_iff check_a922e41480ae_18 e cs
example : tests check_a922e41480ae_18 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第十五条（节选）　鼓励和支持银行业金融机构结合不同地区、规模、行业民营经济组织的实际需求开发金融产品，增强信贷供给与融资需求的适配性，逐步增加民营经济组织贷款占比，合理设置不良贷款容忍度。
政策表述与事项
-/
def check_f6a8a87281b7_15 : Rule := ⟨"", [.encourage, .support], .none, "银行业金融机构结合不同地区、规模、行业民营经济组织的实际需求开发金融产品，增强信贷供给与融资需求的适配性，逐步增加民营经济组织贷款占比，合理设置不良贷款容忍度"⟩
theorem rule_f6a8a87281b7_15 (e : Evidence) (cs : List Claim) :
    review check_f6a8a87281b7_15 e cs = .matchesText ↔ applies check_f6a8a87281b7_15 e cs :=
  matches_iff check_f6a8a87281b7_15 e cs
example : tests check_f6a8a87281b7_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第十七条（节选）　鼓励和支持保险机构开发适应不同行业、不同规模民营经济组织特点的保险产品，在依法合规的前提下，推广信用保险、贷款保证保险和科技保险等，优化融资性信保业务服务，健全风险分散机制。
政策表述与事项
-/
def check_f6a8a87281b7_17 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发适应不同行业、不同规模民营经济组织特点的保险产品，在依法合规的前提下，推广信用保险、贷款保证保险和科技保险等，优化融资性信保业务服务，健全风险分散机制"⟩
theorem rule_f6a8a87281b7_17 (e : Evidence) (cs : List Claim) :
    review check_f6a8a87281b7_17 e cs = .matchesText ↔ applies check_f6a8a87281b7_17 e cs :=
  matches_iff check_f6a8a87281b7_17 e cs
example : tests check_f6a8a87281b7_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第十九条（节选）　鼓励银行业金融机构优化授信评价机制，合理确定民营经济组织的授信额度，为资信良好的民营经济组织融资提供便利。
政策表述与事项
-/
def check_f6a8a87281b7_19 : Rule := ⟨"", [.encourage], .none, "银行业金融机构优化授信评价机制，合理确定民营经济组织的授信额度，为资信良好的民营经济组织融资提供便利"⟩
theorem rule_f6a8a87281b7_19 (e : Evidence) (cs : List Claim) :
    review check_f6a8a87281b7_19 e cs = .matchesText ↔ applies check_f6a8a87281b7_19 e cs :=
  matches_iff check_f6a8a87281b7_19 e cs
example : tests check_f6a8a87281b7_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第三十七条（节选）　支持民营经济组织与高等学校、科研院所等创新合作机制，建立创新联合体。
政策表述与事项
-/
def check_f6a8a87281b7_37 : Rule := ⟨"", [.support], .none, "民营经济组织与高等学校、科研院所等创新合作机制，建立创新联合体"⟩
theorem rule_f6a8a87281b7_37 (e : Evidence) (cs : List Claim) :
    review check_f6a8a87281b7_37 e cs = .matchesText ↔ applies check_f6a8a87281b7_37 e cs :=
  matches_iff check_f6a8a87281b7_37 e cs
example : tests check_f6a8a87281b7_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第二十五条（节选）　引导农民和农业经营主体建设温室、大棚等农业设施，合理开发利用当地热量资源，提高农业生产效率和效益。
政策表述与事项
-/
def check_bae668b900a5_25 : Rule := ⟨"", [.guide], .none, "农民和农业经营主体建设温室、大棚等农业设施，合理开发利用当地热量资源，提高农业生产效率和效益"⟩
theorem rule_bae668b900a5_25 (e : Evidence) (cs : List Claim) :
    review check_bae668b900a5_25 e cs = .matchesText ↔ applies check_bae668b900a5_25 e cs :=
  matches_iff check_bae668b900a5_25 e cs
example : tests check_bae668b900a5_25 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第七条（节选）　本省鼓励利用社会资本，通过市场化运作等方式，推动多元主体参与流域治理。
政策表述与事项
-/
def check_6f3c9167d9fc_7 : Rule := ⟨"本省", [.encourage], .none, "利用社会资本，通过市场化运作等方式，推动多元主体参与流域治理"⟩
theorem rule_6f3c9167d9fc_7 (e : Evidence) (cs : List Claim) :
    review check_6f3c9167d9fc_7 e cs = .matchesText ↔ applies check_6f3c9167d9fc_7 e cs :=
  matches_iff check_6f3c9167d9fc_7 e cs
example : tests check_6f3c9167d9fc_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第十九条（节选）　鼓励各地结合水利工程的兴建和改造，建设水利风景区，改善水生态环境，拓展水利的社会服务功能。
政策表述与事项
-/
def check_35e914854612_19 : Rule := ⟨"", [.encourage], .none, "各地结合水利工程的兴建和改造，建设水利风景区，改善水生态环境，拓展水利的社会服务功能"⟩
theorem rule_35e914854612_19 (e : Evidence) (cs : List Claim) :
    review check_35e914854612_19 e cs = .matchesText ↔ applies check_35e914854612_19 e cs :=
  matches_iff check_35e914854612_19 e cs
example : tests check_35e914854612_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第八条（节选）　鼓励和支持群团组织、事业单位、社会组织在司法行政部门指导下，利用自身资源依法提供法律援助。
政策表述与事项
-/
def check_78fa0e06bc4f_8 : Rule := ⟨"", [.encourage, .support], .none, "群团组织、事业单位、社会组织在司法行政部门指导下，利用自身资源依法提供法律援助"⟩
theorem rule_78fa0e06bc4f_8 (e : Evidence) (cs : List Claim) :
    review check_78fa0e06bc4f_8 e cs = .matchesText ↔ applies check_78fa0e06bc4f_8 e cs :=
  matches_iff check_78fa0e06bc4f_8 e cs
example : tests check_78fa0e06bc4f_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第十条（节选）　鼓励和支持法律援助机构在案件办理和质量评估、人员培训、业务交流、宣传教育等方面深化区域协作，提高法律援助服务水平。
政策表述与事项
-/
def check_78fa0e06bc4f_10 : Rule := ⟨"", [.encourage, .support], .none, "法律援助机构在案件办理和质量评估、人员培训、业务交流、宣传教育等方面深化区域协作，提高法律援助服务水平"⟩
theorem rule_78fa0e06bc4f_10 (e : Evidence) (cs : List Claim) :
    review check_78fa0e06bc4f_10 e cs = .matchesText ↔ applies check_78fa0e06bc4f_10 e cs :=
  matches_iff check_78fa0e06bc4f_10 e cs
example : tests check_78fa0e06bc4f_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第十四条（节选）　鼓励和支持符合条件的个人作为法律援助志愿者，依法提供法律援助。
政策表述与资格
-/
def check_78fa0e06bc4f_14 : Rule := ⟨"", [.encourage, .support], .qualification "符合条件的", "个人作为法律援助志愿者，依法提供法律援助"⟩
theorem rule_78fa0e06bc4f_14 (e : Evidence) (cs : List Claim) :
    review check_78fa0e06bc4f_14 e cs = .matchesText ↔ applies check_78fa0e06bc4f_14 e cs :=
  matches_iff check_78fa0e06bc4f_14 e cs
example : tests check_78fa0e06bc4f_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第二十五条（节选）　鼓励设置火灾自动报警系统的单位，按照国家有关技术标准与城市消防远程监控系统联网。
政策表述与事项
-/
def check_7f6d626aee9b_25 : Rule := ⟨"", [.encourage], .none, "设置火灾自动报警系统的单位，按照国家有关技术标准与城市消防远程监控系统联网"⟩
theorem rule_7f6d626aee9b_25 (e : Evidence) (cs : List Claim) :
    review check_7f6d626aee9b_25 e cs = .matchesText ↔ applies check_7f6d626aee9b_25 e cs :=
  matches_iff check_7f6d626aee9b_25 e cs
example : tests check_7f6d626aee9b_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第八条（节选）　鼓励并支持渔业生产者依法自愿成立或者参加渔业专业合作经济组织，建立风险共担、利益共享的协作关系。
政策表述与事项
-/
def check_02a90266dee8_8 : Rule := ⟨"", [.encourage, .support], .none, "渔业生产者依法自愿成立或者参加渔业专业合作经济组织，建立风险共担、利益共享的协作关系"⟩
theorem rule_02a90266dee8_8 (e : Evidence) (cs : List Claim) :
    review check_02a90266dee8_8 e cs = .matchesText ↔ applies check_02a90266dee8_8 e cs :=
  matches_iff check_02a90266dee8_8 e cs
example : tests check_02a90266dee8_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第六条（节选）　鼓励国内外经济组织和个人依法投资建设、经营港口，引进先进技术和管理经验。
政策表述与事项
-/
def check_eec7fa385f1c_6 : Rule := ⟨"", [.encourage], .none, "国内外经济组织和个人依法投资建设、经营港口，引进先进技术和管理经验"⟩
theorem rule_eec7fa385f1c_6 (e : Evidence) (cs : List Claim) :
    review check_eec7fa385f1c_6 e cs = .matchesText ↔ applies check_eec7fa385f1c_6 e cs :=
  matches_iff check_eec7fa385f1c_6 e cs
example : tests check_eec7fa385f1c_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第四十二条（节选）　鼓励和支持港口经营人和航运企业加强国际国内合作，开辟和加密内外贸集装箱航线，建设集装箱中转中心，构建内外贸互补、干支线配套、近远洋兼备的集装箱航线体系；
政策表述与事项
-/
def check_eec7fa385f1c_42 : Rule := ⟨"", [.encourage, .support], .none, "港口经营人和航运企业加强国际国内合作，开辟和加密内外贸集装箱航线，建设集装箱中转中心，构建内外贸互补、干支线配套、近远洋兼备的集装箱航线体系"⟩
theorem rule_eec7fa385f1c_42 (e : Evidence) (cs : List Claim) :
    review check_eec7fa385f1c_42 e cs = .matchesText ↔ applies check_eec7fa385f1c_42 e cs :=
  matches_iff check_eec7fa385f1c_42 e cs
example : tests check_eec7fa385f1c_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第五十二条（节选）　鼓励和支持港口经营人提升港口安全生产智能化水平，运用智能巡检机器人、无人机巡查及安全监管平台等手段，推动高危作业场所和环节实现重要设施设备实时监测、智能感知和风险预警。
政策表述与事项
-/
def check_eec7fa385f1c_52 : Rule := ⟨"", [.encourage, .support], .none, "港口经营人提升港口安全生产智能化水平，运用智能巡检机器人、无人机巡查及安全监管平台等手段，推动高危作业场所和环节实现重要设施设备实时监测、智能感知和风险预警"⟩
theorem rule_eec7fa385f1c_52 (e : Evidence) (cs : List Claim) :
    review check_eec7fa385f1c_52 e cs = .matchesText ↔ applies check_eec7fa385f1c_52 e cs :=
  matches_iff check_eec7fa385f1c_52 e cs
example : tests check_eec7fa385f1c_52 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第四十三条（节选）　鼓励湿地生态保护地区与湿地生态受益地区人民政府通过协商或者市场机制，采取资金补偿、对口协作、产业帮扶、人才培训、共建园区、购买生态产品和服务等方式进行地区间横向生态保护补偿。
政策表述与事项
-/
def check_a1e3bca57542_43 : Rule := ⟨"", [.encourage], .none, "湿地生态保护地区与湿地生态受益地区人民政府通过协商或者市场机制，采取资金补偿、对口协作、产业帮扶、人才培训、共建园区、购买生态产品和服务等方式进行地区间横向生态保护补偿"⟩
theorem rule_a1e3bca57542_43 (e : Evidence) (cs : List Claim) :
    review check_a1e3bca57542_43 e cs = .matchesText ↔ applies check_a1e3bca57542_43 e cs :=
  matches_iff check_a1e3bca57542_43 e cs
example : tests check_a1e3bca57542_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第九条（节选）　支持本省港口与天津港等周边省份港口合作共建环渤海世界级港口群，打造便捷出海口。
政策表述与事项
-/
def check_6271251644c5_9 : Rule := ⟨"", [.support], .none, "本省港口与天津港等周边省份港口合作共建环渤海世界级港口群，打造便捷出海口"⟩
theorem rule_6271251644c5_9 (e : Evidence) (cs : List Claim) :
    review check_6271251644c5_9 e cs = .matchesText ↔ applies check_6271251644c5_9 e cs :=
  matches_iff check_6271251644c5_9 e cs
example : tests check_6271251644c5_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第十九条（节选）　鼓励商品批发市场与零售门店、电商平台加强渠道对接，完善商品集散、分拨、储运等功能，推动传统商品批发市场转型升级。
政策表述与事项
-/
def check_6271251644c5_19 : Rule := ⟨"", [.encourage], .none, "商品批发市场与零售门店、电商平台加强渠道对接，完善商品集散、分拨、储运等功能，推动传统商品批发市场转型升级"⟩
theorem rule_6271251644c5_19 (e : Evidence) (cs : List Claim) :
    review check_6271251644c5_19 e cs = .matchesText ↔ applies check_6271251644c5_19 e cs :=
  matches_iff check_6271251644c5_19 e cs
example : tests check_6271251644c5_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第二十条（节选）　鼓励商贸企业扩大源头直采范围，建立商品准入和质量管理机制，探索发展自有品牌。
政策表述与事项
-/
def check_6271251644c5_20 : Rule := ⟨"", [.encourage], .none, "商贸企业扩大源头直采范围，建立商品准入和质量管理机制，探索发展自有品牌"⟩
theorem rule_6271251644c5_20 (e : Evidence) (cs : List Claim) :
    review check_6271251644c5_20 e cs = .matchesText ↔ applies check_6271251644c5_20 e cs :=
  matches_iff check_6271251644c5_20 e cs
example : tests check_6271251644c5_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第二十二条（节选）　鼓励供销合作社举办或者组织参与订货会等活动，展示销售特色农产品；
政策表述与事项
-/
def check_6271251644c5_22 : Rule := ⟨"", [.encourage], .none, "供销合作社举办或者组织参与订货会等活动，展示销售特色农产品"⟩
theorem rule_6271251644c5_22 (e : Evidence) (cs : List Claim) :
    review check_6271251644c5_22 e cs = .matchesText ↔ applies check_6271251644c5_22 e cs :=
  matches_iff check_6271251644c5_22 e cs
example : tests check_6271251644c5_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第二十三条（节选）　鼓励和支持企业参加国际博览会、交易会、展销会等，参与行业研讨、产品推介，深化国际经贸交流合作。
政策表述与事项
-/
def check_6271251644c5_23 : Rule := ⟨"", [.encourage, .support], .none, "企业参加国际博览会、交易会、展销会等，参与行业研讨、产品推介，深化国际经贸交流合作"⟩
theorem rule_6271251644c5_23 (e : Evidence) (cs : List Claim) :
    review check_6271251644c5_23 e cs = .matchesText ↔ applies check_6271251644c5_23 e cs :=
  matches_iff check_6271251644c5_23 e cs
example : tests check_6271251644c5_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第二十六条（节选）　鼓励有条件的地区或者企业结合产业发展特点，建设产业电子商务平台和电子商务园区，培育产业电商。
政策表述与资格
-/
def check_6271251644c5_26 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区或者企业结合产业发展特点，建设产业电子商务平台和电子商务园区，培育产业电商"⟩
theorem rule_6271251644c5_26 (e : Evidence) (cs : List Claim) :
    review check_6271251644c5_26 e cs = .matchesText ↔ applies check_6271251644c5_26 e cs :=
  matches_iff check_6271251644c5_26 e cs
example : tests check_6271251644c5_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第二十七条（节选）　支持有条件的设区的市按照企业运营、市场运作方式，借助机场、铁路、港口场站建设跨境电商物流基地，引入、培育跨境电商企业和专业服务机构，完善海关指定监管场地、保税物流中心等配套功能设施，优化跨境电商服务供给。
政策表述与资格
-/
def check_6271251644c5_27 : Rule := ⟨"", [.support], .qualification "有条件的", "设区的市按照企业运营、市场运作方式，借助机场、铁路、港口场站建设跨境电商物流基地，引入、培育跨境电商企业和专业服务机构，完善海关指定监管场地、保税物流中心等配套功能设施，优化跨境电商服务供给"⟩
theorem rule_6271251644c5_27 (e : Evidence) (cs : List Claim) :
    review check_6271251644c5_27 e cs = .matchesText ↔ applies check_6271251644c5_27 e cs :=
  matches_iff check_6271251644c5_27 e cs
example : tests check_6271251644c5_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第二十八条（节选）　支持推进大宗商品交易中心建设，完善交易结算、交割及相关服务；
政策表述与事项
-/
def check_6271251644c5_28 : Rule := ⟨"", [.support], .none, "推进大宗商品交易中心建设，完善交易结算、交割及相关服务"⟩
theorem rule_6271251644c5_28 (e : Evidence) (cs : List Claim) :
    review check_6271251644c5_28 e cs = .matchesText ↔ applies check_6271251644c5_28 e cs :=
  matches_iff check_6271251644c5_28 e cs
example : tests check_6271251644c5_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第四十四条（节选）　鼓励和支持商贸企业加快转型，发展自有品牌，建设具有地域特色、社会广泛认同的品牌企业。
政策表述与事项
-/
def check_6271251644c5_44 : Rule := ⟨"", [.encourage, .support], .none, "商贸企业加快转型，发展自有品牌，建设具有地域特色、社会广泛认同的品牌企业"⟩
theorem rule_6271251644c5_44 (e : Evidence) (cs : List Claim) :
    review check_6271251644c5_44 e cs = .matchesText ↔ applies check_6271251644c5_44 e cs :=
  matches_iff check_6271251644c5_44 e cs
example : tests check_6271251644c5_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第四十九条（节选）　省人民政府支持海关、边检等口岸检查检验机构创新货物贸易监管制度，优化通关流程，完善通关服务，提升数字化水平。
政策表述与事项
-/
def check_6271251644c5_49 : Rule := ⟨"省人民政府", [.support], .none, "海关、边检等口岸检查检验机构创新货物贸易监管制度，优化通关流程，完善通关服务，提升数字化水平"⟩
theorem rule_6271251644c5_49 (e : Evidence) (cs : List Claim) :
    review check_6271251644c5_49 e cs = .matchesText ↔ applies check_6271251644c5_49 e cs :=
  matches_iff check_6271251644c5_49 e cs
example : tests check_6271251644c5_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文节选
第五十二条（节选）　鼓励企业推动仓配运智能一体化、数字孪生、人工智能等技术应用，创新无人运输、无人装卸、智慧仓储等应用场景。
政策表述与事项
-/
def check_6271251644c5_52 : Rule := ⟨"", [.encourage], .none, "企业推动仓配运智能一体化、数字孪生、人工智能等技术应用，创新无人运输、无人装卸、智慧仓储等应用场景"⟩
theorem rule_6271251644c5_52 (e : Evidence) (cs : List Claim) :
    review check_6271251644c5_52 e cs = .matchesText ↔ applies check_6271251644c5_52 e cs :=
  matches_iff check_6271251644c5_52 e cs
example : tests check_6271251644c5_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第二十八条（节选）　鼓励新能源发电经营主体通过自建、租赁、购买储能设施或者购买储能容量的方式，增强调峰上网能力。
政策表述与事项
-/
def check_7cba8fe9d43a_28 : Rule := ⟨"", [.encourage], .none, "新能源发电经营主体通过自建、租赁、购买储能设施或者购买储能容量的方式，增强调峰上网能力"⟩
theorem rule_7cba8fe9d43a_28 (e : Evidence) (cs : List Claim) :
    review check_7cba8fe9d43a_28 e cs = .matchesText ↔ applies check_7cba8fe9d43a_28 e cs :=
  matches_iff check_7cba8fe9d43a_28 e cs
example : tests check_7cba8fe9d43a_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第七条（节选）　鼓励畜禽屠宰企业、畜禽产品经营者依法成立行业组织，发挥协调和自律作用。
政策表述与事项
-/
def check_66b50374a6d6_7 : Rule := ⟨"", [.encourage], .none, "畜禽屠宰企业、畜禽产品经营者依法成立行业组织，发挥协调和自律作用"⟩
theorem rule_66b50374a6d6_7 (e : Evidence) (cs : List Claim) :
    review check_66b50374a6d6_7 e cs = .matchesText ↔ applies check_66b50374a6d6_7 e cs :=
  matches_iff check_66b50374a6d6_7 e cs
example : tests check_66b50374a6d6_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第十八条（节选）　鼓励信用主体以声明、自主申报、社会承诺等形式，向省社会信用信息平台提供自身社会信用信息，并保证社会信用信息的合法、真实、完整。
政策表述与事项
-/
def check_c80fa973b298_18 : Rule := ⟨"", [.encourage], .none, "信用主体以声明、自主申报、社会承诺等形式，向省社会信用信息平台提供自身社会信用信息，并保证社会信用信息的合法、真实、完整"⟩
theorem rule_c80fa973b298_18 (e : Evidence) (cs : List Claim) :
    review check_c80fa973b298_18 e cs = .matchesText ↔ applies check_c80fa973b298_18 e cs :=
  matches_iff check_c80fa973b298_18 e cs
example : tests check_c80fa973b298_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第三十六条（节选）　鼓励信用服务机构应用大数据等技术开发和创新具有自主知识产权的信用产品，扩大信用产品的使用范围。
政策表述与事项
-/
def check_c80fa973b298_36 : Rule := ⟨"", [.encourage], .none, "信用服务机构应用大数据等技术开发和创新具有自主知识产权的信用产品，扩大信用产品的使用范围"⟩
theorem rule_c80fa973b298_36 (e : Evidence) (cs : List Claim) :
    review check_c80fa973b298_36 e cs = .matchesText ↔ applies check_c80fa973b298_36 e cs :=
  matches_iff check_c80fa973b298_36 e cs
example : tests check_c80fa973b298_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第六十二条（节选）　鼓励和引导金融机构创新种业金融产品，为种业企业和个人提供金融服务。
政策表述与事项
-/
def check_072129e34398_62 : Rule := ⟨"", [.encourage, .guide], .none, "金融机构创新种业金融产品，为种业企业和个人提供金融服务"⟩
theorem rule_072129e34398_62 (e : Evidence) (cs : List Claim) :
    review check_072129e34398_62 e cs = .matchesText ↔ applies check_072129e34398_62 e cs :=
  matches_iff check_072129e34398_62 e cs
example : tests check_072129e34398_62 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第三十二条（节选）　各级人民政府鼓励和支持境内外组织和个人兴办、联办科普设施，捐助建立科普基金，发展科普公益事业。
政策表述与事项
-/
def check_a84fe293e96d_32 : Rule := ⟨"各级人民政府", [.encourage, .support], .none, "境内外组织和个人兴办、联办科普设施，捐助建立科普基金，发展科普公益事业"⟩
theorem rule_a84fe293e96d_32 (e : Evidence) (cs : List Claim) :
    review check_a84fe293e96d_32 e cs = .matchesText ↔ applies check_a84fe293e96d_32 e cs :=
  matches_iff check_a84fe293e96d_32 e cs
example : tests check_a84fe293e96d_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第五十条（节选）　鼓励和支持企业设立研发资金，加大研发投入，开展自主研发。
政策表述与事项
-/
def check_cbd3cffa2f55_50 : Rule := ⟨"", [.encourage, .support], .none, "企业设立研发资金，加大研发投入，开展自主研发"⟩
theorem rule_cbd3cffa2f55_50 (e : Evidence) (cs : List Claim) :
    review check_cbd3cffa2f55_50 e cs = .matchesText ↔ applies check_cbd3cffa2f55_50 e cs :=
  matches_iff check_cbd3cffa2f55_50 e cs
example : tests check_cbd3cffa2f55_50 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第六十条（节选）　鼓励利用财政性资金设立且已转制为企业的科学技术研究开发机构完善现代企业制度，吸引社会资本参与科学技术创新活动，建立市场化收入分配机制。
政策表述与事项
-/
def check_cbd3cffa2f55_60 : Rule := ⟨"", [.encourage], .none, "利用财政性资金设立且已转制为企业的科学技术研究开发机构完善现代企业制度，吸引社会资本参与科学技术创新活动，建立市场化收入分配机制"⟩
theorem rule_cbd3cffa2f55_60 (e : Evidence) (cs : List Claim) :
    review check_cbd3cffa2f55_60 e cs = .matchesText ↔ applies check_cbd3cffa2f55_60 e cs :=
  matches_iff check_cbd3cffa2f55_60 e cs
example : tests check_cbd3cffa2f55_60 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第十七条（节选）　鼓励各级各类学校和终身教育培训机构利用互联网、移动通讯等资源，向社会开放教育课程，促进终身教育发展。
政策表述与事项
-/
def check_1b439d67e303_17 : Rule := ⟨"", [.encourage], .none, "各级各类学校和终身教育培训机构利用互联网、移动通讯等资源，向社会开放教育课程，促进终身教育发展"⟩
theorem rule_1b439d67e303_17 (e : Evidence) (cs : List Claim) :
    review check_1b439d67e303_17 e cs = .matchesText ↔ applies check_1b439d67e303_17 e cs :=
  matches_iff check_1b439d67e303_17 e cs
example : tests check_1b439d67e303_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第五十二条（节选）　鼓励和支持保险机构开展绿化保险，逐步扩大绿化保险品种和范围。
政策表述与事项
-/
def check_9227b2ae6c0c_52 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开展绿化保险，逐步扩大绿化保险品种和范围"⟩
theorem rule_9227b2ae6c0c_52 (e : Evidence) (cs : List Claim) :
    review check_9227b2ae6c0c_52 e cs = .matchesText ↔ applies check_9227b2ae6c0c_52 e cs :=
  matches_iff check_9227b2ae6c0c_52 e cs
example : tests check_9227b2ae6c0c_52 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文节选
第十二条（节选）　鼓励持有有效法定身份证件的自然人按照自愿原则，向国家统一建设的网络身份认证公共服务平台申领网号、网证。
政策表述与事项
-/
def check_995bdd4c388d_12 : Rule := ⟨"", [.encourage], .none, "持有有效法定身份证件的自然人按照自愿原则，向国家统一建设的网络身份认证公共服务平台申领网号、网证"⟩
theorem rule_995bdd4c388d_12 (e : Evidence) (cs : List Claim) :
    review check_995bdd4c388d_12 e cs = .matchesText ↔ applies check_995bdd4c388d_12 e cs :=
  matches_iff check_995bdd4c388d_12 e cs
example : tests check_995bdd4c388d_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第四十三条（节选）　鼓励律师事务所、公证机构、司法鉴定机构、基层法律服务所对经济困难的老年人提供免费或者优惠服务，对行动不便的老年人提供电话、网上预约或者上门服务。
政策表述与事项
-/
def check_278e2a2c3dd0_43 : Rule := ⟨"", [.encourage], .none, "律师事务所、公证机构、司法鉴定机构、基层法律服务所对经济困难的老年人提供免费或者优惠服务，对行动不便的老年人提供电话、网上预约或者上门服务"⟩
theorem rule_278e2a2c3dd0_43 (e : Evidence) (cs : List Claim) :
    review check_278e2a2c3dd0_43 e cs = .matchesText ↔ applies check_278e2a2c3dd0_43 e cs :=
  matches_iff check_278e2a2c3dd0_43 e cs
example : tests check_278e2a2c3dd0_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第五十三条（节选）　鼓励各级各类学校向老年人开放场地、图书馆、设施设备等资源，为老年人学习提供便利。
政策表述与事项
-/
def check_278e2a2c3dd0_53 : Rule := ⟨"", [.encourage], .none, "各级各类学校向老年人开放场地、图书馆、设施设备等资源，为老年人学习提供便利"⟩
theorem rule_278e2a2c3dd0_53 (e : Evidence) (cs : List Claim) :
    review check_278e2a2c3dd0_53 e cs = .matchesText ↔ applies check_278e2a2c3dd0_53 e cs :=
  matches_iff check_278e2a2c3dd0_53 e cs
example : tests check_278e2a2c3dd0_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第五十条（节选）　鼓励建筑面积达到国家和本省规定规模的宾馆、办公楼、住宅小区、学校等建设项目，配套建设再生水利用设施。
政策表述与事项
-/
def check_353a25516855_50 : Rule := ⟨"", [.encourage], .none, "建筑面积达到国家和本省规定规模的宾馆、办公楼、住宅小区、学校等建设项目，配套建设再生水利用设施"⟩
theorem rule_353a25516855_50 (e : Evidence) (cs : List Claim) :
    review check_353a25516855_50 e cs = .matchesText ↔ applies check_353a25516855_50 e cs :=
  matches_iff check_353a25516855_50 e cs
example : tests check_353a25516855_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第五十三条（节选）　鼓励微咸水分布区在农业、工业和生态等领域，因地制宜开发、科学利用微咸水。
政策表述与事项
-/
def check_353a25516855_53 : Rule := ⟨"", [.encourage], .none, "微咸水分布区在农业、工业和生态等领域，因地制宜开发、科学利用微咸水"⟩
theorem rule_353a25516855_53 (e : Evidence) (cs : List Claim) :
    review check_353a25516855_53 e cs = .matchesText ↔ applies check_353a25516855_53 e cs :=
  matches_iff check_353a25516855_53 e cs
example : tests check_353a25516855_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第五十四条（节选）　鼓励沿海地区进行海水淡化和海水直接利用，节约淡水资源。
政策表述与事项
-/
def check_353a25516855_54 : Rule := ⟨"", [.encourage], .none, "沿海地区进行海水淡化和海水直接利用，节约淡水资源"⟩
theorem rule_353a25516855_54 (e : Evidence) (cs : List Claim) :
    review check_353a25516855_54 e cs = .matchesText ↔ applies check_353a25516855_54 e cs :=
  matches_iff check_353a25516855_54 e cs
example : tests check_353a25516855_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第五十六条（节选）　鼓励煤炭矿区及周边工业企业建设矿坑水净化和利用设施，促进矿坑水利用。
政策表述与事项
-/
def check_353a25516855_56 : Rule := ⟨"", [.encourage], .none, "煤炭矿区及周边工业企业建设矿坑水净化和利用设施，促进矿坑水利用"⟩
theorem rule_353a25516855_56 (e : Evidence) (cs : List Claim) :
    review check_353a25516855_56 e cs = .matchesText ↔ applies check_353a25516855_56 e cs :=
  matches_iff check_353a25516855_56 e cs
example : tests check_353a25516855_56 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第二十五条（节选）　鼓励采用热电冷联产、多能互补、能源梯级利用、分布式能源、能源互联网等技术，提高热能综合利用率。
政策表述与事项
-/
def check_4c37fd95da13_25 : Rule := ⟨"", [.encourage], .none, "采用热电冷联产、多能互补、能源梯级利用、分布式能源、能源互联网等技术，提高热能综合利用率"⟩
theorem rule_4c37fd95da13_25 (e : Evidence) (cs : List Claim) :
    review check_4c37fd95da13_25 e cs = .matchesText ↔ applies check_4c37fd95da13_25 e cs :=
  matches_iff check_4c37fd95da13_25 e cs
example : tests check_4c37fd95da13_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第三十二条（节选）　鼓励港口建设和使用岸电设备，为靠港船舶和码头设施的货物装卸、航道清淤、照明厨炊等生产生活提供电力。
政策表述与事项
-/
def check_4c37fd95da13_32 : Rule := ⟨"", [.encourage], .none, "港口建设和使用岸电设备，为靠港船舶和码头设施的货物装卸、航道清淤、照明厨炊等生产生活提供电力"⟩
theorem rule_4c37fd95da13_32 (e : Evidence) (cs : List Claim) :
    review check_4c37fd95da13_32 e cs = .matchesText ↔ applies check_4c37fd95da13_32 e cs :=
  matches_iff check_4c37fd95da13_32 e cs
example : tests check_4c37fd95da13_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第四十二条（节选）　鼓励支持先进高效的节能设备、节能产品产业化和推广应用，提高节能产业比重，发挥节能产业支撑作用。
政策表述与事项
-/
def check_4c37fd95da13_42 : Rule := ⟨"", [.encourage, .support], .none, "先进高效的节能设备、节能产品产业化和推广应用，提高节能产业比重，发挥节能产业支撑作用"⟩
theorem rule_4c37fd95da13_42 (e : Evidence) (cs : List Claim) :
    review check_4c37fd95da13_42 e cs = .matchesText ↔ applies check_4c37fd95da13_42 e cs :=
  matches_iff check_4c37fd95da13_42 e cs
example : tests check_4c37fd95da13_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第五十条（节选）　鼓励企业进行节能产品认证，取得节能产品认证证书的产品、设备优先列入政府采购目录。
政策表述与事项
-/
def check_4c37fd95da13_50 : Rule := ⟨"", [.encourage], .none, "企业进行节能产品认证，取得节能产品认证证书的产品、设备优先列入政府采购目录"⟩
theorem rule_4c37fd95da13_50 (e : Evidence) (cs : List Claim) :
    review check_4c37fd95da13_50 e cs = .matchesText ↔ applies check_4c37fd95da13_50 e cs :=
  matches_iff check_4c37fd95da13_50 e cs
example : tests check_4c37fd95da13_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第五十一条（节选）　县级以上人民政府鼓励企业利用技术优势和管理经验，组建专业化节能服务机构，推动节能服务机构实现规模化经营；
政策表述与事项
-/
def check_4c37fd95da13_51 : Rule := ⟨"县级以上人民政府", [.encourage], .none, "企业利用技术优势和管理经验，组建专业化节能服务机构，推动节能服务机构实现规模化经营"⟩
theorem rule_4c37fd95da13_51 (e : Evidence) (cs : List Claim) :
    review check_4c37fd95da13_51 e cs = .matchesText ↔ applies check_4c37fd95da13_51 e cs :=
  matches_iff check_4c37fd95da13_51 e cs
example : tests check_4c37fd95da13_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第六十二条（节选）　鼓励和引导退役军人人数较多的用人单位明确内部机构或者人员具体负责退役军人服务工作。
政策表述与事项
-/
def check_9542cafb405c_62 : Rule := ⟨"", [.encourage, .guide], .none, "退役军人人数较多的用人单位明确内部机构或者人员具体负责退役军人服务工作"⟩
theorem rule_9542cafb405c_62 (e : Evidence) (cs : List Claim) :
    review check_9542cafb405c_62 e cs = .matchesText ↔ applies check_9542cafb405c_62 e cs :=
  matches_iff check_9542cafb405c_62 e cs
example : tests check_9542cafb405c_62 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第八条（节选）　鼓励道路运输以及相关业务实行规模化、集约化经营，使用符合国家标准的节能环保车辆，推广大数据、云计算、电子支付、互联网等信息技术在经营和管理领域的应用。
政策表述与事项
-/
def check_58bf283e4050_8 : Rule := ⟨"", [.encourage], .none, "道路运输以及相关业务实行规模化、集约化经营，使用符合国家标准的节能环保车辆，推广大数据、云计算、电子支付、互联网等信息技术在经营和管理领域的应用"⟩
theorem rule_58bf283e4050_8 (e : Evidence) (cs : List Claim) :
    review check_58bf283e4050_8 e cs = .matchesText ↔ applies check_58bf283e4050_8 e cs :=
  matches_iff check_58bf283e4050_8 e cs
example : tests check_58bf283e4050_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第二十七条（节选）　鼓励支持社会组织和个人经文物主管部门批准，对长城点段进行认领保护并签订认领协议，履行保护义务。
政策表述与事项
-/
def check_ef59704e481b_27 : Rule := ⟨"", [.encourage, .support], .none, "社会组织和个人经文物主管部门批准，对长城点段进行认领保护并签订认领协议，履行保护义务"⟩
theorem rule_ef59704e481b_27 (e : Evidence) (cs : List Claim) :
    review check_ef59704e481b_27 e cs = .matchesText ↔ applies check_ef59704e481b_27 e cs :=
  matches_iff check_ef59704e481b_27 e cs
example : tests check_ef59704e481b_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第四十二条（节选）　鼓励高等学校、科研单位、文化机构、社会团体和个人设立长城保护研究机构，开展资源调查、科学研究和学术交流等。
政策表述与事项
-/
def check_ef59704e481b_42 : Rule := ⟨"", [.encourage], .none, "高等学校、科研单位、文化机构、社会团体和个人设立长城保护研究机构，开展资源调查、科学研究和学术交流等"⟩
theorem rule_ef59704e481b_42 (e : Evidence) (cs : List Claim) :
    review check_ef59704e481b_42 e cs = .matchesText ↔ applies check_ef59704e481b_42 e cs :=
  matches_iff check_ef59704e481b_42 e cs
example : tests check_ef59704e481b_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第四十三条（节选）　鼓励以长城为主题的文化产品开发和文艺作品创作，解读长城历史，阐释长城价值，弘扬长城精神。
政策表述与事项
-/
def check_ef59704e481b_43 : Rule := ⟨"", [.encourage], .none, "以长城为主题的文化产品开发和文艺作品创作，解读长城历史，阐释长城价值，弘扬长城精神"⟩
theorem rule_ef59704e481b_43 (e : Evidence) (cs : List Claim) :
    review check_ef59704e481b_43 e cs = .matchesText ↔ applies check_ef59704e481b_43 e cs :=
  matches_iff check_ef59704e481b_43 e cs
example : tests check_ef59704e481b_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第四十四条（节选）　支持设立长城博物馆、展览馆和文化馆，宣传展示长城实体文物和历史沿革、体系构成、建造技艺、精神内涵等。
政策表述与事项
-/
def check_ef59704e481b_44 : Rule := ⟨"", [.support], .none, "设立长城博物馆、展览馆和文化馆，宣传展示长城实体文物和历史沿革、体系构成、建造技艺、精神内涵等"⟩
theorem rule_ef59704e481b_44 (e : Evidence) (cs : List Claim) :
    review check_ef59704e481b_44 e cs = .matchesText ↔ applies check_ef59704e481b_44 e cs :=
  matches_iff check_ef59704e481b_44 e cs
example : tests check_ef59704e481b_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第九条（节选）　鼓励和支持轨道快线构建数智化运营安全体系，推广应用新技术、新能源、新装备、新材料，推动轨道快线绿色智慧安全发展。
政策表述与事项
-/
def check_0c61d0d66c1f_9 : Rule := ⟨"", [.encourage, .support], .none, "轨道快线构建数智化运营安全体系，推广应用新技术、新能源、新装备、新材料，推动轨道快线绿色智慧安全发展"⟩
theorem rule_0c61d0d66c1f_9 (e : Evidence) (cs : List Claim) :
    review check_0c61d0d66c1f_9 e cs = .matchesText ↔ applies check_0c61d0d66c1f_9 e cs :=
  matches_iff check_0c61d0d66c1f_9 e cs
example : tests check_0c61d0d66c1f_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第六十四条（节选）　鼓励企业、社会团体或者个人，对已关闭或者废弃矿山依法进行科学、市场化治理恢复。
政策表述与事项
-/
def check_907bf1a50a3d_64 : Rule := ⟨"", [.encourage], .none, "企业、社会团体或者个人，对已关闭或者废弃矿山依法进行科学、市场化治理恢复"⟩
theorem rule_907bf1a50a3d_64 (e : Evidence) (cs : List Claim) :
    review check_907bf1a50a3d_64 e cs = .matchesText ↔ applies check_907bf1a50a3d_64 e cs :=
  matches_iff check_907bf1a50a3d_64 e cs
example : tests check_907bf1a50a3d_64 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第八条（节选）　鼓励单位和个人通过捐赠、志愿服务等形式，参与衡水湖保护和治理工作。
政策表述与事项
-/
def check_98953e5f8e97_8 : Rule := ⟨"", [.encourage], .none, "单位和个人通过捐赠、志愿服务等形式，参与衡水湖保护和治理工作"⟩
theorem rule_98953e5f8e97_8 (e : Evidence) (cs : List Claim) :
    review check_98953e5f8e97_8 e cs = .matchesText ↔ applies check_98953e5f8e97_8 e cs :=
  matches_iff check_98953e5f8e97_8 e cs
example : tests check_98953e5f8e97_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第四十六条（节选）　鼓励科研机构、高等院校、企业等围绕衡水湖保护和治理开展技术创新和示范应用，推广先进适用的新技术、新工艺、新设备，推进衡水湖生态持续健康发展。
政策表述与事项
-/
def check_98953e5f8e97_46 : Rule := ⟨"", [.encourage], .none, "科研机构、高等院校、企业等围绕衡水湖保护和治理开展技术创新和示范应用，推广先进适用的新技术、新工艺、新设备，推进衡水湖生态持续健康发展"⟩
theorem rule_98953e5f8e97_46 (e : Evidence) (cs : List Claim) :
    review check_98953e5f8e97_46 e cs = .matchesText ↔ applies check_98953e5f8e97_46 e cs :=
  matches_iff check_98953e5f8e97_46 e cs
example : tests check_98953e5f8e97_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
