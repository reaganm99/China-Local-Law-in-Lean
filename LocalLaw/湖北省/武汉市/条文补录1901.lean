import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第四十七条（节选）　鼓励社会公众和企业以植树、认捐、认养、认管等多种形式的公益活动以及志愿者行动，参与风景区管理与维护。
政策表述与事项
-/
def check_423e666bec29_47 : Rule := ⟨"", [.encourage], .none, "社会公众和企业以植树、认捐、认养、认管等多种形式的公益活动以及志愿者行动，参与风景区管理与维护"⟩
theorem rule_423e666bec29_47 (e : Evidence) (cs : List Claim) :
    review check_423e666bec29_47 e cs = .matchesText ↔ applies check_423e666bec29_47 e cs :=
  matches_iff check_423e666bec29_47 e cs
example : tests check_423e666bec29_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第十八条（节选）　鼓励和引导有条件的区域提高供水设施标准，采取系统治理、整体提升的方式，推进高品质饮用水工程建设。
政策表述与资格
-/
def check_91bbf04d9f30_18 : Rule := ⟨"", [.encourage, .guide], .qualification "有条件的", "区域提高供水设施标准，采取系统治理、整体提升的方式，推进高品质饮用水工程建设"⟩
theorem rule_91bbf04d9f30_18 (e : Evidence) (cs : List Claim) :
    review check_91bbf04d9f30_18 e cs = .matchesText ↔ applies check_91bbf04d9f30_18 e cs :=
  matches_iff check_91bbf04d9f30_18 e cs
example : tests check_91bbf04d9f30_18 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第十四条（节选）　鼓励具有科技成果转化能力的社会团体、组织和个人，依法建立科技成果转化服务机构，开展科技成果转化的有偿服务。
政策表述与事项
-/
def check_ce65f8a77d3f_14 : Rule := ⟨"", [.encourage], .none, "具有科技成果转化能力的社会团体、组织和个人，依法建立科技成果转化服务机构，开展科技成果转化的有偿服务"⟩
theorem rule_ce65f8a77d3f_14 (e : Evidence) (cs : List Claim) :
    review check_ce65f8a77d3f_14 e cs = .matchesText ↔ applies check_ce65f8a77d3f_14 e cs :=
  matches_iff check_ce65f8a77d3f_14 e cs
example : tests check_ce65f8a77d3f_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第九条（节选）　鼓励公民参加全民健身活动，增进身心健康。
政策表述与事项
-/
def check_bb68b8c52b37_9 : Rule := ⟨"", [.encourage], .none, "公民参加全民健身活动，增进身心健康"⟩
theorem rule_bb68b8c52b37_9 (e : Evidence) (cs : List Claim) :
    review check_bb68b8c52b37_9 e cs = .matchesText ↔ applies check_bb68b8c52b37_9 e cs :=
  matches_iff check_bb68b8c52b37_9 e cs
example : tests check_bb68b8c52b37_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第三十条（节选）　鼓励社会力量开展全民健身活动，对其举办的公益性全民健身活动或者体育竞赛给予扶持和资助。
政策表述与事项
-/
def check_bb68b8c52b37_30 : Rule := ⟨"", [.encourage], .none, "社会力量开展全民健身活动，对其举办的公益性全民健身活动或者体育竞赛给予扶持和资助"⟩
theorem rule_bb68b8c52b37_30 (e : Evidence) (cs : List Claim) :
    review check_bb68b8c52b37_30 e cs = .matchesText ↔ applies check_bb68b8c52b37_30 e cs :=
  matches_iff check_bb68b8c52b37_30 e cs
example : tests check_bb68b8c52b37_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第七条（节选）　鼓励广播、电视、报刊、网络等媒体和通信运营商广泛开展关心、帮助老年人的宣传教育活动，营造敬老、养老、助老的社会氛围。
政策表述与事项
-/
def check_44df46b30abd_7 : Rule := ⟨"", [.encourage], .none, "广播、电视、报刊、网络等媒体和通信运营商广泛开展关心、帮助老年人的宣传教育活动，营造敬老、养老、助老的社会氛围"⟩
theorem rule_44df46b30abd_7 (e : Evidence) (cs : List Claim) :
    review check_44df46b30abd_7 e cs = .matchesText ↔ applies check_44df46b30abd_7 e cs :=
  matches_iff check_44df46b30abd_7 e cs
example : tests check_44df46b30abd_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第十六条（节选）　倡导家庭成员与老年人共同生活或者就近居住，承担照料责任。
政策表述与事项
-/
def check_44df46b30abd_16 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住，承担照料责任"⟩
theorem rule_44df46b30abd_16 (e : Evidence) (cs : List Claim) :
    review check_44df46b30abd_16 e cs = .matchesText ↔ applies check_44df46b30abd_16 e cs :=
  matches_iff check_44df46b30abd_16 e cs
example : tests check_44df46b30abd_16 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第二十五条（节选）　鼓励互联网企业开发面向老年人各种活动场景的监测提醒功能，利用大数据方便老年人的居家出行、健康管理和应急处置。
政策表述与事项
-/
def check_44df46b30abd_25 : Rule := ⟨"", [.encourage], .none, "互联网企业开发面向老年人各种活动场景的监测提醒功能，利用大数据方便老年人的居家出行、健康管理和应急处置"⟩
theorem rule_44df46b30abd_25 (e : Evidence) (cs : List Claim) :
    review check_44df46b30abd_25 e cs = .matchesText ↔ applies check_44df46b30abd_25 e cs :=
  matches_iff check_44df46b30abd_25 e cs
example : tests check_44df46b30abd_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第三十四条（节选）　鼓励社会力量投资兴办养老机构，为老年人提供多样化、市场化养老服务。
政策表述与事项
-/
def check_44df46b30abd_34 : Rule := ⟨"", [.encourage], .none, "社会力量投资兴办养老机构，为老年人提供多样化、市场化养老服务"⟩
theorem rule_44df46b30abd_34 (e : Evidence) (cs : List Claim) :
    review check_44df46b30abd_34 e cs = .matchesText ↔ applies check_44df46b30abd_34 e cs :=
  matches_iff check_44df46b30abd_34 e cs
example : tests check_44df46b30abd_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第四十七条（节选）　支持医疗机构为老年人提供中医健康咨询评估、干预调理、随访管理等治未病服务，并与养老机构开展合作，提供中医药服务。
政策表述与事项
-/
def check_44df46b30abd_47 : Rule := ⟨"", [.support], .none, "医疗机构为老年人提供中医健康咨询评估、干预调理、随访管理等治未病服务，并与养老机构开展合作，提供中医药服务"⟩
theorem rule_44df46b30abd_47 (e : Evidence) (cs : List Claim) :
    review check_44df46b30abd_47 e cs = .matchesText ↔ applies check_44df46b30abd_47 e cs :=
  matches_iff check_44df46b30abd_47 e cs
example : tests check_44df46b30abd_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第十七条（节选）　鼓励商会、行业协会、民办非企业单位、民商事仲裁机构等设立商事调解组织，在投资、贸易、金融、房地产、工程承包、运输、知识产权、技术转让等商事领域开展商事纠纷调解服务。
政策表述与事项
-/
def check_a15f76180be2_17 : Rule := ⟨"", [.encourage], .none, "商会、行业协会、民办非企业单位、民商事仲裁机构等设立商事调解组织，在投资、贸易、金融、房地产、工程承包、运输、知识产权、技术转让等商事领域开展商事纠纷调解服务"⟩
theorem rule_a15f76180be2_17 (e : Evidence) (cs : List Claim) :
    review check_a15f76180be2_17 e cs = .matchesText ↔ applies check_a15f76180be2_17 e cs :=
  matches_iff check_a15f76180be2_17 e cs
example : tests check_a15f76180be2_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第二十一条（节选）　鼓励和引导当事人在法律法规规定的范围内优先通过协商、谈判等方式自行达成和解。
政策表述与事项
-/
def check_a15f76180be2_21 : Rule := ⟨"", [.encourage, .guide], .none, "当事人在法律法规规定的范围内优先通过协商、谈判等方式自行达成和解"⟩
theorem rule_a15f76180be2_21 (e : Evidence) (cs : List Claim) :
    review check_a15f76180be2_21 e cs = .matchesText ↔ applies check_a15f76180be2_21 e cs :=
  matches_iff check_a15f76180be2_21 e cs
example : tests check_a15f76180be2_21 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第四十四条（节选）　鼓励和引导社会资本参与循环经济项目建设。
政策表述与事项
-/
def check_f13be06f7fe1_44 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与循环经济项目建设"⟩
theorem rule_f13be06f7fe1_44 (e : Evidence) (cs : List Claim) :
    review check_f13be06f7fe1_44 e cs = .matchesText ↔ applies check_f13be06f7fe1_44 e cs :=
  matches_iff check_f13be06f7fe1_44 e cs
example : tests check_f13be06f7fe1_44 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第二十三条（节选）　鼓励多种形式兴办学前特殊教育机构，开展学前残疾儿童的早期教育。
政策表述与事项
-/
def check_088f7da97324_23 : Rule := ⟨"", [.encourage], .none, "多种形式兴办学前特殊教育机构，开展学前残疾儿童的早期教育"⟩
theorem rule_088f7da97324_23 (e : Evidence) (cs : List Claim) :
    review check_088f7da97324_23 e cs = .matchesText ↔ applies check_088f7da97324_23 e cs :=
  matches_iff check_088f7da97324_23 e cs
example : tests check_088f7da97324_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第十条（节选）　鼓励自然人、法人、非法人组织向市场监督管理部门或者红十字会举报冒用、滥用、篡改红十字标志和名称或者利用红十字标志和名称牟利的行为。
政策表述与事项
-/
def check_40b5b63a820c_10 : Rule := ⟨"", [.encourage], .none, "自然人、法人、非法人组织向市场监督管理部门或者红十字会举报冒用、滥用、篡改红十字标志和名称或者利用红十字标志和名称牟利的行为"⟩
theorem rule_40b5b63a820c_10 (e : Evidence) (cs : List Claim) :
    review check_40b5b63a820c_10 e cs = .matchesText ↔ applies check_40b5b63a820c_10 e cs :=
  matches_iff check_40b5b63a820c_10 e cs
example : tests check_40b5b63a820c_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第十二条（节选）　鼓励会展场所、体育场馆、影剧院、车站、码头、机场、公园、商场和宾馆等公共场所经营管理者为红十字会开展宣传、募捐等公益活动提供场所和其他便利条件，减免相关费用。
政策表述与事项
-/
def check_40b5b63a820c_12 : Rule := ⟨"", [.encourage], .none, "会展场所、体育场馆、影剧院、车站、码头、机场、公园、商场和宾馆等公共场所经营管理者为红十字会开展宣传、募捐等公益活动提供场所和其他便利条件，减免相关费用"⟩
theorem rule_40b5b63a820c_12 (e : Evidence) (cs : List Claim) :
    review check_40b5b63a820c_12 e cs = .matchesText ↔ applies check_40b5b63a820c_12 e cs :=
  matches_iff check_40b5b63a820c_12 e cs
example : tests check_40b5b63a820c_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第三十条（节选）　鼓励国家机关、事业单位向社会开放其所属停车场，供社会车辆错时停放。
政策表述与事项
-/
def check_d0d85bf6baa2_30 : Rule := ⟨"", [.encourage], .none, "国家机关、事业单位向社会开放其所属停车场，供社会车辆错时停放"⟩
theorem rule_d0d85bf6baa2_30 (e : Evidence) (cs : List Claim) :
    review check_d0d85bf6baa2_30 e cs = .matchesText ↔ applies check_d0d85bf6baa2_30 e cs :=
  matches_iff check_d0d85bf6baa2_30 e cs
example : tests check_d0d85bf6baa2_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第十一条（节选）　鼓励、支持市容环境卫生的科学技术研究，推广、运用先进技术，提高市容环境卫生水平。
政策表述与事项
-/
def check_9ac0f760eb03_11 : Rule := ⟨"", [.encourage, .support], .none, "市容环境卫生的科学技术研究，推广、运用先进技术，提高市容环境卫生水平"⟩
theorem rule_9ac0f760eb03_11 (e : Evidence) (cs : List Claim) :
    review check_9ac0f760eb03_11 e cs = .matchesText ↔ applies check_9ac0f760eb03_11 e cs :=
  matches_iff check_9ac0f760eb03_11 e cs
example : tests check_9ac0f760eb03_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第三十四条（节选）　鼓励、引导志愿服务与专业社工在社区工作等服务领域有效结合，提升志愿服务专业化水平。
政策表述与事项
-/
def check_365b5dc7a592_34 : Rule := ⟨"", [.encourage, .guide], .none, "志愿服务与专业社工在社区工作等服务领域有效结合，提升志愿服务专业化水平"⟩
theorem rule_365b5dc7a592_34 (e : Evidence) (cs : List Claim) :
    review check_365b5dc7a592_34 e cs = .matchesText ↔ applies check_365b5dc7a592_34 e cs :=
  matches_iff check_365b5dc7a592_34 e cs
example : tests check_365b5dc7a592_34 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第三十八条（节选）　鼓励国家机关、企业事业单位在招考公务员、招生、征兵、聘用员工等方面，在同等条件下优先录用、录取、征集和聘用星级志愿者。
政策表述与事项
-/
def check_365b5dc7a592_38 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位在招考公务员、招生、征兵、聘用员工等方面，在同等条件下优先录用、录取、征集和聘用星级志愿者"⟩
theorem rule_365b5dc7a592_38 (e : Evidence) (cs : List Claim) :
    review check_365b5dc7a592_38 e cs = .matchesText ↔ applies check_365b5dc7a592_38 e cs :=
  matches_iff check_365b5dc7a592_38 e cs
example : tests check_365b5dc7a592_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第十二条（节选）　鼓励自然人、法人和非法人组织兴办各类技术交易中介服务机构，为技术交易提供场所、技术信息、技术论证、技术评估、技术经纪、技术产权交易、技术招标代理等服务。
政策表述与事项
-/
def check_95c40482375e_12 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织兴办各类技术交易中介服务机构，为技术交易提供场所、技术信息、技术论证、技术评估、技术经纪、技术产权交易、技术招标代理等服务"⟩
theorem rule_95c40482375e_12 (e : Evidence) (cs : List Claim) :
    review check_95c40482375e_12 e cs = .matchesText ↔ applies check_95c40482375e_12 e cs :=
  matches_iff check_95c40482375e_12 e cs
example : tests check_95c40482375e_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第十四条（节选）　鼓励成立技术交易信用征信机构，依法开展技术交易信用信息的采集、加工和评价活动。
政策表述与事项
-/
def check_95c40482375e_14 : Rule := ⟨"", [.encourage], .none, "成立技术交易信用征信机构，依法开展技术交易信用信息的采集、加工和评价活动"⟩
theorem rule_95c40482375e_14 (e : Evidence) (cs : List Claim) :
    review check_95c40482375e_14 e cs = .matchesText ↔ applies check_95c40482375e_14 e cs :=
  matches_iff check_95c40482375e_14 e cs
example : tests check_95c40482375e_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第十五条（节选）　支持科技领军企业牵头组建体系化、任务型创新联合体，承担国家重大攻关任务，开展产业共性技术、基础前沿技术和关键核心技术研发攻关，开放创新资源和应用场景，带动产业上中下游企业融通创新。
政策表述与事项
-/
def check_0a33ebb02b22_15 : Rule := ⟨"", [.support], .none, "科技领军企业牵头组建体系化、任务型创新联合体，承担国家重大攻关任务，开展产业共性技术、基础前沿技术和关键核心技术研发攻关，开放创新资源和应用场景，带动产业上中下游企业融通创新"⟩
theorem rule_0a33ebb02b22_15 (e : Evidence) (cs : List Claim) :
    review check_0a33ebb02b22_15 e cs = .matchesText ↔ applies check_0a33ebb02b22_15 e cs :=
  matches_iff check_0a33ebb02b22_15 e cs
example : tests check_0a33ebb02b22_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第十八条（节选）　鼓励高等学校、科研院所、医疗卫生机构等单位结合自身优势，面向科技前沿和产业需求，强化有组织科研，促进基础研究和应用研究融通创新，推动原始创新。
政策表述与事项
-/
def check_0a33ebb02b22_18 : Rule := ⟨"", [.encourage], .none, "高等学校、科研院所、医疗卫生机构等单位结合自身优势，面向科技前沿和产业需求，强化有组织科研，促进基础研究和应用研究融通创新，推动原始创新"⟩
theorem rule_0a33ebb02b22_18 (e : Evidence) (cs : List Claim) :
    review check_0a33ebb02b22_18 e cs = .matchesText ↔ applies check_0a33ebb02b22_18 e cs :=
  matches_iff check_0a33ebb02b22_18 e cs
example : tests check_0a33ebb02b22_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第三十二条（节选）　鼓励和支持高等学校、科研院所、企业、新型研发机构和个人投资建设概念验证中心、小试中试基地和检验检测机构，为科技成果的技术概念验证、中试熟化、投产前试验或者试生产以及检验检测等活动提供服务。
政策表述与事项
-/
def check_0a33ebb02b22_32 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研院所、企业、新型研发机构和个人投资建设概念验证中心、小试中试基地和检验检测机构，为科技成果的技术概念验证、中试熟化、投产前试验或者试生产以及检验检测等活动提供服务"⟩
theorem rule_0a33ebb02b22_32 (e : Evidence) (cs : List Claim) :
    review check_0a33ebb02b22_32 e cs = .matchesText ↔ applies check_0a33ebb02b22_32 e cs :=
  matches_iff check_0a33ebb02b22_32 e cs
example : tests check_0a33ebb02b22_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第四十一条（节选）　支持商业银行设立科技支行、科技金融事业部等相对独立的科技专营机构，单列科技型企业贷款规模，实施优惠内部资金转移定价，在授信审批和激励考核方面实行差异化管理，适当提高对科技型企业不良贷款的容忍度。
政策表述与事项
-/
def check_0a33ebb02b22_41 : Rule := ⟨"", [.support], .none, "商业银行设立科技支行、科技金融事业部等相对独立的科技专营机构，单列科技型企业贷款规模，实施优惠内部资金转移定价，在授信审批和激励考核方面实行差异化管理，适当提高对科技型企业不良贷款的容忍度"⟩
theorem rule_0a33ebb02b22_41 (e : Evidence) (cs : List Claim) :
    review check_0a33ebb02b22_41 e cs = .matchesText ↔ applies check_0a33ebb02b22_41 e cs :=
  matches_iff check_0a33ebb02b22_41 e cs
example : tests check_0a33ebb02b22_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第四十三条（节选）　鼓励保险机构设立科技专营机构，开发科技型企业专属的产品和服务，建立科技保险理赔快速通道，为科技型企业在重大技术攻关和产品研发、生产、销售环节以及数据安全、知识产权保护等方面提供保险保障。
政策表述与事项
-/
def check_0a33ebb02b22_43 : Rule := ⟨"", [.encourage], .none, "保险机构设立科技专营机构，开发科技型企业专属的产品和服务，建立科技保险理赔快速通道，为科技型企业在重大技术攻关和产品研发、生产、销售环节以及数据安全、知识产权保护等方面提供保险保障"⟩
theorem rule_0a33ebb02b22_43 (e : Evidence) (cs : List Claim) :
    review check_0a33ebb02b22_43 e cs = .matchesText ↔ applies check_0a33ebb02b22_43 e cs :=
  matches_iff check_0a33ebb02b22_43 e cs
example : tests check_0a33ebb02b22_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第五条（节选）　鼓励和支持企事业单位、社会组织结合自身特点，积极参与文明行为促进工作。
政策表述与事项
-/
def check_5d0326d43d71_5 : Rule := ⟨"", [.encourage, .support], .none, "企事业单位、社会组织结合自身特点，积极参与文明行为促进工作"⟩
theorem rule_5d0326d43d71_5 (e : Evidence) (cs : List Claim) :
    review check_5d0326d43d71_5 e cs = .matchesText ↔ applies check_5d0326d43d71_5 e cs :=
  matches_iff check_5d0326d43d71_5 e cs
example : tests check_5d0326d43d71_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第九条（节选）　倡导文明健康的休闲娱乐方式。
政策表述与事项
-/
def check_5d0326d43d71_9 : Rule := ⟨"", [.advocate], .none, "文明健康的休闲娱乐方式"⟩
theorem rule_5d0326d43d71_9 (e : Evidence) (cs : List Claim) :
    review check_5d0326d43d71_9 e cs = .matchesText ↔ applies check_5d0326d43d71_9 e cs :=
  matches_iff check_5d0326d43d71_9 e cs
example : tests check_5d0326d43d71_9 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第十一条（节选）　倡导语言文明，用语礼貌。
政策表述与事项
-/
def check_5d0326d43d71_11 : Rule := ⟨"", [.advocate], .none, "语言文明，用语礼貌"⟩
theorem rule_5d0326d43d71_11 (e : Evidence) (cs : List Claim) :
    review check_5d0326d43d71_11 e cs = .matchesText ↔ applies check_5d0326d43d71_11 e cs :=
  matches_iff check_5d0326d43d71_11 e cs
example : tests check_5d0326d43d71_11 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第十五条（节选）　鼓励和倡导爱国守法、诚实守信、勤勉敬业、恪尽职守。
政策表述与事项
-/
def check_5d0326d43d71_15 : Rule := ⟨"", [.encourage, .advocate], .none, "爱国守法、诚实守信、勤勉敬业、恪尽职守"⟩
theorem rule_5d0326d43d71_15 (e : Evidence) (cs : List Claim) :
    review check_5d0326d43d71_15 e cs = .matchesText ↔ applies check_5d0326d43d71_15 e cs :=
  matches_iff check_5d0326d43d71_15 e cs
example : tests check_5d0326d43d71_15 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第十七条（节选）　鼓励和支持尊老扶幼、助残助学、扶弱济困、赈灾救灾、医疗援助等慈善公益活动，保障慈善活动当事人的合法权益。
政策表述与事项
-/
def check_5d0326d43d71_17 : Rule := ⟨"", [.encourage, .support], .none, "尊老扶幼、助残助学、扶弱济困、赈灾救灾、医疗援助等慈善公益活动，保障慈善活动当事人的合法权益"⟩
theorem rule_5d0326d43d71_17 (e : Evidence) (cs : List Claim) :
    review check_5d0326d43d71_17 e cs = .matchesText ↔ applies check_5d0326d43d71_17 e cs :=
  matches_iff check_5d0326d43d71_17 e cs
example : tests check_5d0326d43d71_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第十八条（节选）　鼓励无偿献血、捐献人体（遗体）组织及器官的行为。
政策表述与事项
-/
def check_5d0326d43d71_18 : Rule := ⟨"", [.encourage], .none, "无偿献血、捐献人体（遗体）组织及器官的行为"⟩
theorem rule_5d0326d43d71_18 (e : Evidence) (cs : List Claim) :
    review check_5d0326d43d71_18 e cs = .matchesText ↔ applies check_5d0326d43d71_18 e cs :=
  matches_iff check_5d0326d43d71_18 e cs
example : tests check_5d0326d43d71_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第三十八条（节选）　鼓励单位和个人对文明行为促进工作提出意见和建议，劝阻、制止不文明行为。
政策表述与事项
-/
def check_5d0326d43d71_38 : Rule := ⟨"", [.encourage], .none, "单位和个人对文明行为促进工作提出意见和建议，劝阻、制止不文明行为"⟩
theorem rule_5d0326d43d71_38 (e : Evidence) (cs : List Claim) :
    review check_5d0326d43d71_38 e cs = .matchesText ↔ applies check_5d0326d43d71_38 e cs :=
  matches_iff check_5d0326d43d71_38 e cs
example : tests check_5d0326d43d71_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第十二条（节选）　鼓励投资者按照本市旅游发展规划投资旅游业，开发旅游资源；
政策表述与事项
-/
def check_8ae7d6606ffe_12 : Rule := ⟨"", [.encourage], .none, "投资者按照本市旅游发展规划投资旅游业，开发旅游资源"⟩
theorem rule_8ae7d6606ffe_12 (e : Evidence) (cs : List Claim) :
    review check_8ae7d6606ffe_12 e cs = .matchesText ↔ applies check_8ae7d6606ffe_12 e cs :=
  matches_iff check_8ae7d6606ffe_12 e cs
example : tests check_8ae7d6606ffe_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第二十八条（节选）　鼓励旅游经营者建立旅游电子商务平台，开发网上信息查询、预订和支付等服务功能，为旅游者提供真实、可靠、便捷的旅游服务信息，实现网上旅游交易。
政策表述与事项
-/
def check_8ae7d6606ffe_28 : Rule := ⟨"", [.encourage], .none, "旅游经营者建立旅游电子商务平台，开发网上信息查询、预订和支付等服务功能，为旅游者提供真实、可靠、便捷的旅游服务信息，实现网上旅游交易"⟩
theorem rule_8ae7d6606ffe_28 (e : Evidence) (cs : List Claim) :
    review check_8ae7d6606ffe_28 e cs = .matchesText ↔ applies check_8ae7d6606ffe_28 e cs :=
  matches_iff check_8ae7d6606ffe_28 e cs
example : tests check_8ae7d6606ffe_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第三十九条（节选）　鼓励旅游者自觉抵制以不合理的低价组织的旅游活动，并向旅游主管部门举报违法行为。
政策表述与事项
-/
def check_8ae7d6606ffe_39 : Rule := ⟨"", [.encourage], .none, "旅游者自觉抵制以不合理的低价组织的旅游活动，并向旅游主管部门举报违法行为"⟩
theorem rule_8ae7d6606ffe_39 (e : Evidence) (cs : List Claim) :
    review check_8ae7d6606ffe_39 e cs = .matchesText ↔ applies check_8ae7d6606ffe_39 e cs :=
  matches_iff check_8ae7d6606ffe_39 e cs
example : tests check_8ae7d6606ffe_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第六条（节选）　鼓励新闻媒体、智能网联汽车相关企业和社会组织开展智能网联汽车宣传，推动智能网联汽车科普和应用体验，营造智能网联汽车发展良好环境。
政策表述与事项
-/
def check_b436d893e56e_6 : Rule := ⟨"", [.encourage], .none, "新闻媒体、智能网联汽车相关企业和社会组织开展智能网联汽车宣传，推动智能网联汽车科普和应用体验，营造智能网联汽车发展良好环境"⟩
theorem rule_b436d893e56e_6 (e : Evidence) (cs : List Claim) :
    review check_b436d893e56e_6 e cs = .matchesText ↔ applies check_b436d893e56e_6 e cs :=
  matches_iff check_b436d893e56e_6 e cs
example : tests check_b436d893e56e_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第八条（节选）　支持以科技创新推动智能网联汽车产业发展和创新应用，推动智能网联汽车由交通工具向移动智能终端、储能单元和数字空间转变，推动汽车、能源、交通、信息通信、人工智能等多领域融合创新发展。
政策表述与事项
-/
def check_b436d893e56e_8 : Rule := ⟨"", [.support], .none, "以科技创新推动智能网联汽车产业发展和创新应用，推动智能网联汽车由交通工具向移动智能终端、储能单元和数字空间转变，推动汽车、能源、交通、信息通信、人工智能等多领域融合创新发展"⟩
theorem rule_b436d893e56e_8 (e : Evidence) (cs : List Claim) :
    review check_b436d893e56e_8 e cs = .matchesText ↔ applies check_b436d893e56e_8 e cs :=
  matches_iff check_b436d893e56e_8 e cs
example : tests check_b436d893e56e_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第四十二条（节选）　鼓励行业协会、产业联盟、企业、科研机构、高等学校牵头或者参与制定智能网联汽车相关国际标准、国家标准、地方标准和行业标准，依法制定相关团体标准和企业标准。
政策表述与事项
-/
def check_b436d893e56e_42 : Rule := ⟨"", [.encourage], .none, "行业协会、产业联盟、企业、科研机构、高等学校牵头或者参与制定智能网联汽车相关国际标准、国家标准、地方标准和行业标准，依法制定相关团体标准和企业标准"⟩
theorem rule_b436d893e56e_42 (e : Evidence) (cs : List Claim) :
    review check_b436d893e56e_42 e cs = .matchesText ↔ applies check_b436d893e56e_42 e cs :=
  matches_iff check_b436d893e56e_42 e cs
example : tests check_b436d893e56e_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第七条（节选）　鼓励、支持机动车和非道路移动机械排气污染防治科学技术研究，推广应用排气污染防治先进技术。
政策表述与事项
-/
def check_3e1c0df76e8c_7 : Rule := ⟨"", [.encourage, .support], .none, "机动车和非道路移动机械排气污染防治科学技术研究，推广应用排气污染防治先进技术"⟩
theorem rule_3e1c0df76e8c_7 (e : Evidence) (cs : List Claim) :
    review check_3e1c0df76e8c_7 e cs = .matchesText ↔ applies check_3e1c0df76e8c_7 e cs :=
  matches_iff check_3e1c0df76e8c_7 e cs
example : tests check_3e1c0df76e8c_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第八条（节选）　鼓励开展气象灾害防御相关科学技术研究和技术创新，推广应用气象灾害防御先进技术，培养气象专业人才，开展国际合作与交流。
政策表述与事项
-/
def check_319b0441d5e1_8 : Rule := ⟨"", [.encourage], .none, "开展气象灾害防御相关科学技术研究和技术创新，推广应用气象灾害防御先进技术，培养气象专业人才，开展国际合作与交流"⟩
theorem rule_319b0441d5e1_8 (e : Evidence) (cs : List Claim) :
    review check_319b0441d5e1_8 e cs = .matchesText ↔ applies check_319b0441d5e1_8 e cs :=
  matches_iff check_319b0441d5e1_8 e cs
example : tests check_319b0441d5e1_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第三十二条（节选）　鼓励志愿者、志愿者组织根据自身能力，参加气象灾害防御科普宣传、应急演练，有序参与医疗救助、心理疏导和灾后重建等活动。
政策表述与事项
-/
def check_319b0441d5e1_32 : Rule := ⟨"", [.encourage], .none, "志愿者、志愿者组织根据自身能力，参加气象灾害防御科普宣传、应急演练，有序参与医疗救助、心理疏导和灾后重建等活动"⟩
theorem rule_319b0441d5e1_32 (e : Evidence) (cs : List Claim) :
    review check_319b0441d5e1_32 e cs = .matchesText ↔ applies check_319b0441d5e1_32 e cs :=
  matches_iff check_319b0441d5e1_32 e cs
example : tests check_319b0441d5e1_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第二十条（节选）　支持汉剧代表性传承人、汉剧名家设立汉剧传习所、工作室，开展带徒授艺等传习活动。
政策表述与事项
-/
def check_2113465f2545_20 : Rule := ⟨"", [.support], .none, "汉剧代表性传承人、汉剧名家设立汉剧传习所、工作室，开展带徒授艺等传习活动"⟩
theorem rule_2113465f2545_20 (e : Evidence) (cs : List Claim) :
    review check_2113465f2545_20 e cs = .matchesText ↔ applies check_2113465f2545_20 e cs :=
  matches_iff check_2113465f2545_20 e cs
example : tests check_2113465f2545_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第二十二条（节选）　鼓励和支持自然人、法人和非法人组织在有效保护汉剧核心价值和技艺的基础上，对汉剧进行创新性发展，提升汉剧的生命力和影响力。
政策表述与事项
-/
def check_2113465f2545_22 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和非法人组织在有效保护汉剧核心价值和技艺的基础上，对汉剧进行创新性发展，提升汉剧的生命力和影响力"⟩
theorem rule_2113465f2545_22 (e : Evidence) (cs : List Claim) :
    review check_2113465f2545_22 e cs = .matchesText ↔ applies check_2113465f2545_22 e cs :=
  matches_iff check_2113465f2545_22 e cs
example : tests check_2113465f2545_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第二十四条（节选）　鼓励图书馆、文化馆、博物馆、档案馆、青少年活动中心、基层文化活动中心等公共文化机构和各类商业经营场所，开展汉剧的展示、演出、研究、收藏等活动；
政策表述与事项
-/
def check_2113465f2545_24 : Rule := ⟨"", [.encourage], .none, "图书馆、文化馆、博物馆、档案馆、青少年活动中心、基层文化活动中心等公共文化机构和各类商业经营场所，开展汉剧的展示、演出、研究、收藏等活动"⟩
theorem rule_2113465f2545_24 (e : Evidence) (cs : List Claim) :
    review check_2113465f2545_24 e cs = .matchesText ↔ applies check_2113465f2545_24 e cs :=
  matches_iff check_2113465f2545_24 e cs
example : tests check_2113465f2545_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市汉剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b116ff51bf0
原文节选
第二十六条（节选）　鼓励汉剧院团拓展线上演出市场，建设线上剧院、数字剧场、虚拟场景，制作适合线上观演的汉剧剧目、动漫、短视频和影视剧等优秀作品，培育发展汉剧线上演播新业态。
政策表述与事项
-/
def check_2113465f2545_26 : Rule := ⟨"", [.encourage], .none, "汉剧院团拓展线上演出市场，建设线上剧院、数字剧场、虚拟场景，制作适合线上观演的汉剧剧目、动漫、短视频和影视剧等优秀作品，培育发展汉剧线上演播新业态"⟩
theorem rule_2113465f2545_26 (e : Evidence) (cs : List Claim) :
    review check_2113465f2545_26 e cs = .matchesText ↔ applies check_2113465f2545_26 e cs :=
  matches_iff check_2113465f2545_26 e cs
example : tests check_2113465f2545_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第五条（节选）　鼓励、支持单位和个人为经济困难的公民无偿提供法律服务，对法律援助活动提供捐助。
政策表述与事项
-/
def check_f08b8d734dc0_5 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人为经济困难的公民无偿提供法律服务，对法律援助活动提供捐助"⟩
theorem rule_f08b8d734dc0_5 (e : Evidence) (cs : List Claim) :
    review check_f08b8d734dc0_5 e cs = .matchesText ↔ applies check_f08b8d734dc0_5 e cs :=
  matches_iff check_f08b8d734dc0_5 e cs
example : tests check_f08b8d734dc0_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第六条（节选）　鼓励、支持燃气科学技术研究，推广燃气新工艺、新技术和新产品；
政策表述与事项
-/
def check_6d4f35d209c5_6 : Rule := ⟨"", [.encourage, .support], .none, "燃气科学技术研究，推广燃气新工艺、新技术和新产品"⟩
theorem rule_6d4f35d209c5_6 (e : Evidence) (cs : List Claim) :
    review check_6d4f35d209c5_6 e cs = .matchesText ↔ applies check_6d4f35d209c5_6 e cs :=
  matches_iff check_6d4f35d209c5_6 e cs
example : tests check_6d4f35d209c5_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第二十五条（节选）　倡导低碳、文明出行。
政策表述与事项
-/
def check_bdb807bda002_25 : Rule := ⟨"", [.advocate], .none, "低碳、文明出行"⟩
theorem rule_bdb807bda002_25 (e : Evidence) (cs : List Claim) :
    review check_bdb807bda002_25 e cs = .matchesText ↔ applies check_bdb807bda002_25 e cs :=
  matches_iff check_bdb807bda002_25 e cs
example : tests check_bdb807bda002_25 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第二十六条（节选）　倡导市民选购绿色家具和环保装饰材料，减少使用高污染、高环境风险产品。
政策表述与事项
-/
def check_bdb807bda002_26 : Rule := ⟨"", [.advocate], .none, "市民选购绿色家具和环保装饰材料，减少使用高污染、高环境风险产品"⟩
theorem rule_bdb807bda002_26 (e : Evidence) (cs : List Claim) :
    review check_bdb807bda002_26 e cs = .matchesText ↔ applies check_bdb807bda002_26 e cs :=
  matches_iff check_bdb807bda002_26 e cs
example : tests check_bdb807bda002_26 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第八条（节选）　鼓励和支持在物业管理和服务中运用物联网、人工智能等科技手段，对物业管理区域内的设施设备进行智能化管理，提升物业管理服务品质。
政策表述与事项
-/
def check_e20e554c4e88_8 : Rule := ⟨"", [.encourage, .support], .none, "在物业管理和服务中运用物联网、人工智能等科技手段，对物业管理区域内的设施设备进行智能化管理，提升物业管理服务品质"⟩
theorem rule_e20e554c4e88_8 (e : Evidence) (cs : List Claim) :
    review check_e20e554c4e88_8 e cs = .matchesText ↔ applies check_e20e554c4e88_8 e cs :=
  matches_iff check_e20e554c4e88_8 e cs
example : tests check_e20e554c4e88_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第六十一条（节选）　支持既有住宅加装电梯或者其他无障碍设施，改善居住条件。
政策表述与事项
-/
def check_e20e554c4e88_61 : Rule := ⟨"", [.support], .none, "既有住宅加装电梯或者其他无障碍设施，改善居住条件"⟩
theorem rule_e20e554c4e88_61 (e : Evidence) (cs : List Claim) :
    review check_e20e554c4e88_61 e cs = .matchesText ↔ applies check_e20e554c4e88_61 e cs :=
  matches_iff check_e20e554c4e88_61 e cs
example : tests check_e20e554c4e88_61 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第二十四条（节选）　鼓励和支持企业、高等学校、科研机构、医疗卫生机构、知识产权服务机构等单位参与标准制定，将具有自主知识产权的创新成果转化为国际标准、国家标准、行业标准、地方标准、团体标准，促进知识产权与标准融合创新。
政策表述与事项
-/
def check_be4e22bd5afe_24 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等学校、科研机构、医疗卫生机构、知识产权服务机构等单位参与标准制定，将具有自主知识产权的创新成果转化为国际标准、国家标准、行业标准、地方标准、团体标准，促进知识产权与标准融合创新"⟩
theorem rule_be4e22bd5afe_24 (e : Evidence) (cs : List Claim) :
    review check_be4e22bd5afe_24 e cs = .matchesText ↔ applies check_be4e22bd5afe_24 e cs :=
  matches_iff check_be4e22bd5afe_24 e cs
example : tests check_be4e22bd5afe_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第十六条（节选）　鼓励在村规民约中规定禁毒的内容，并督促遵守。
政策表述与事项
-/
def check_88dc54c14d2b_16 : Rule := ⟨"", [.encourage], .none, "在村规民约中规定禁毒的内容，并督促遵守"⟩
theorem rule_88dc54c14d2b_16 (e : Evidence) (cs : List Claim) :
    review check_88dc54c14d2b_16 e cs = .matchesText ↔ applies check_88dc54c14d2b_16 e cs :=
  matches_iff check_88dc54c14d2b_16 e cs
example : tests check_88dc54c14d2b_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第十一条（节选）　鼓励公民、法人和其他组织申请和运用知识产权，发挥知识产权在建设创新型城市中的作用。
政策表述与事项
-/
def check_7255433f243b_11 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织申请和运用知识产权，发挥知识产权在建设创新型城市中的作用"⟩
theorem rule_7255433f243b_11 (e : Evidence) (cs : List Claim) :
    review check_7255433f243b_11 e cs = .matchesText ↔ applies check_7255433f243b_11 e cs :=
  matches_iff check_7255433f243b_11 e cs
example : tests check_7255433f243b_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第十二条（节选）　鼓励企业独自设立或者与高等学校、科研机构联合设立研究开发机构，增加研究开发投入，自主确立研究开发课题，申报科学技术项目，提升科技创新能力。
政策表述与事项
-/
def check_7255433f243b_12 : Rule := ⟨"", [.encourage], .none, "企业独自设立或者与高等学校、科研机构联合设立研究开发机构，增加研究开发投入，自主确立研究开发课题，申报科学技术项目，提升科技创新能力"⟩
theorem rule_7255433f243b_12 (e : Evidence) (cs : List Claim) :
    review check_7255433f243b_12 e cs = .matchesText ↔ applies check_7255433f243b_12 e cs :=
  matches_iff check_7255433f243b_12 e cs
example : tests check_7255433f243b_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第十三条（节选）　鼓励企业、高等学校、科研机构采取联合开发、委托开发和产学研战略联盟等方式，开展产学研合作。
政策表述与事项
-/
def check_7255433f243b_13 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、科研机构采取联合开发、委托开发和产学研战略联盟等方式，开展产学研合作"⟩
theorem rule_7255433f243b_13 (e : Evidence) (cs : List Claim) :
    review check_7255433f243b_13 e cs = .matchesText ↔ applies check_7255433f243b_13 e cs :=
  matches_iff check_7255433f243b_13 e cs
example : tests check_7255433f243b_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第四十四条（节选）　鼓励担保机构根据科技企业的特点及需要，开展企业股权、专利权、著作权、商标专用权、应收账款等可转让权益的担保业务。
政策表述与事项
-/
def check_7255433f243b_44 : Rule := ⟨"", [.encourage], .none, "担保机构根据科技企业的特点及需要，开展企业股权、专利权、著作权、商标专用权、应收账款等可转让权益的担保业务"⟩
theorem rule_7255433f243b_44 (e : Evidence) (cs : List Claim) :
    review check_7255433f243b_44 e cs = .matchesText ↔ applies check_7255433f243b_44 e cs :=
  matches_iff check_7255433f243b_44 e cs
example : tests check_7255433f243b_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第九条（节选）　鼓励开展终身学习国际交流合作，促进线上、线下国际人文交流。
政策表述与事项
-/
def check_f4d256f462ea_9 : Rule := ⟨"", [.encourage], .none, "开展终身学习国际交流合作，促进线上、线下国际人文交流"⟩
theorem rule_f4d256f462ea_9 (e : Evidence) (cs : List Claim) :
    review check_f4d256f462ea_9 e cs = .matchesText ↔ applies check_f4d256f462ea_9 e cs :=
  matches_iff check_f4d256f462ea_9 e cs
example : tests check_f4d256f462ea_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第十五条（节选）　支持利用闲置房、公园、社区公共服务设施等资源，为老年人提供学习活动场所。
政策表述与事项
-/
def check_f4d256f462ea_15 : Rule := ⟨"", [.support], .none, "利用闲置房、公园、社区公共服务设施等资源，为老年人提供学习活动场所"⟩
theorem rule_f4d256f462ea_15 (e : Evidence) (cs : List Claim) :
    review check_f4d256f462ea_15 e cs = .matchesText ↔ applies check_f4d256f462ea_15 e cs :=
  matches_iff check_f4d256f462ea_15 e cs
example : tests check_f4d256f462ea_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第二十三条（节选）　鼓励和引导机关、企业、科研院所、社会组织和社区等开放共享学习资源，打造多元化的终身学习服务平台，服务和促进全民终身学习。
政策表述与事项
-/
def check_f4d256f462ea_23 : Rule := ⟨"", [.encourage, .guide], .none, "机关、企业、科研院所、社会组织和社区等开放共享学习资源，打造多元化的终身学习服务平台，服务和促进全民终身学习"⟩
theorem rule_f4d256f462ea_23 (e : Evidence) (cs : List Claim) :
    review check_f4d256f462ea_23 e cs = .matchesText ↔ applies check_f4d256f462ea_23 e cs :=
  matches_iff check_f4d256f462ea_23 e cs
example : tests check_f4d256f462ea_23 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第二十五条（节选）　鼓励各类终身学习网络平台配合开放大学推进学习平台互联互通工作，实现终身学习网络资源共建共享，提供专业、实时、便捷的学习服务。
政策表述与事项
-/
def check_f4d256f462ea_25 : Rule := ⟨"", [.encourage], .none, "各类终身学习网络平台配合开放大学推进学习平台互联互通工作，实现终身学习网络资源共建共享，提供专业、实时、便捷的学习服务"⟩
theorem rule_f4d256f462ea_25 (e : Evidence) (cs : List Claim) :
    review check_f4d256f462ea_25 e cs = .matchesText ↔ applies check_f4d256f462ea_25 e cs :=
  matches_iff check_f4d256f462ea_25 e cs
example : tests check_f4d256f462ea_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第二十九条（节选）　鼓励机关、企业事业单位和社会组织与所在社区建立教育联合机制，参与社区教育，开展有组织、多样化的终身学习服务。
政策表述与事项
-/
def check_f4d256f462ea_29 : Rule := ⟨"", [.encourage], .none, "机关、企业事业单位和社会组织与所在社区建立教育联合机制，参与社区教育，开展有组织、多样化的终身学习服务"⟩
theorem rule_f4d256f462ea_29 (e : Evidence) (cs : List Claim) :
    review check_f4d256f462ea_29 e cs = .matchesText ↔ applies check_f4d256f462ea_29 e cs :=
  matches_iff check_f4d256f462ea_29 e cs
example : tests check_f4d256f462ea_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第三十一条（节选）　倡导市民树立终身学习理念，养成自主学习习惯，提高自主学习能力，开展各类适应社会需求、促进个体发展的终身学习。
政策表述与事项
-/
def check_f4d256f462ea_31 : Rule := ⟨"", [.advocate], .none, "市民树立终身学习理念，养成自主学习习惯，提高自主学习能力，开展各类适应社会需求、促进个体发展的终身学习"⟩
theorem rule_f4d256f462ea_31 (e : Evidence) (cs : List Claim) :
    review check_f4d256f462ea_31 e cs = .matchesText ↔ applies check_f4d256f462ea_31 e cs :=
  matches_iff check_f4d256f462ea_31 e cs
example : tests check_f4d256f462ea_31 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第三十二条（节选）　鼓励创建终身学习品牌，建设学习型机关、学习型企业、学习型社区和学习型家庭等学习型组织，争创学习型个人。
政策表述与事项
-/
def check_f4d256f462ea_32 : Rule := ⟨"", [.encourage], .none, "创建终身学习品牌，建设学习型机关、学习型企业、学习型社区和学习型家庭等学习型组织，争创学习型个人"⟩
theorem rule_f4d256f462ea_32 (e : Evidence) (cs : List Claim) :
    review check_f4d256f462ea_32 e cs = .matchesText ↔ applies check_f4d256f462ea_32 e cs :=
  matches_iff check_f4d256f462ea_32 e cs
example : tests check_f4d256f462ea_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第六条（节选）　鼓励遗体捐献行为，树立尊重捐献人的社会风尚。
政策表述与事项
-/
def check_40e4c52f193b_6 : Rule := ⟨"", [.encourage], .none, "遗体捐献行为，树立尊重捐献人的社会风尚"⟩
theorem rule_40e4c52f193b_6 (e : Evidence) (cs : List Claim) :
    review check_40e4c52f193b_6 e cs = .matchesText ↔ applies check_40e4c52f193b_6 e cs :=
  matches_iff check_40e4c52f193b_6 e cs
example : tests check_40e4c52f193b_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第六条（节选）　鼓励、引导社会资金参与非物质文化遗产保护工作。
政策表述与事项
-/
def check_4d444733aee1_6 : Rule := ⟨"", [.encourage, .guide], .none, "社会资金参与非物质文化遗产保护工作"⟩
theorem rule_4d444733aee1_6 (e : Evidence) (cs : List Claim) :
    review check_4d444733aee1_6 e cs = .matchesText ↔ applies check_4d444733aee1_6 e cs :=
  matches_iff check_4d444733aee1_6 e cs
example : tests check_4d444733aee1_6 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第二十六条（节选）　鼓励、支持建立非物质文化遗产传承基地（园区），为非物质文化遗产代表性项目的代表性传承人设立工作室，开展传承、传播活动。
政策表述与事项
-/
def check_4d444733aee1_26 : Rule := ⟨"", [.encourage, .support], .none, "建立非物质文化遗产传承基地（园区），为非物质文化遗产代表性项目的代表性传承人设立工作室，开展传承、传播活动"⟩
theorem rule_4d444733aee1_26 (e : Evidence) (cs : List Claim) :
    review check_4d444733aee1_26 e cs = .matchesText ↔ applies check_4d444733aee1_26 e cs :=
  matches_iff check_4d444733aee1_26 e cs
example : tests check_4d444733aee1_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第二十九条（节选）　鼓励、支持依法开展非物质文化遗产代表性项目的国内外合作与交流，提高非物质文化遗产的影响力，弘扬中华民族优秀传统文化。
政策表述与事项
-/
def check_4d444733aee1_29 : Rule := ⟨"", [.encourage, .support], .none, "依法开展非物质文化遗产代表性项目的国内外合作与交流，提高非物质文化遗产的影响力，弘扬中华民族优秀传统文化"⟩
theorem rule_4d444733aee1_29 (e : Evidence) (cs : List Claim) :
    review check_4d444733aee1_29 e cs = .matchesText ↔ applies check_4d444733aee1_29 e cs :=
  matches_iff check_4d444733aee1_29 e cs
example : tests check_4d444733aee1_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第三十条（节选）　鼓励、支持公民、法人和其他组织在有效保护的基础上，合理利用非物质文化遗产资源，开发具有地方特色的传统文化产品和服务。
政策表述与事项
-/
def check_4d444733aee1_30 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织在有效保护的基础上，合理利用非物质文化遗产资源，开发具有地方特色的传统文化产品和服务"⟩
theorem rule_4d444733aee1_30 (e : Evidence) (cs : List Claim) :
    review check_4d444733aee1_30 e cs = .matchesText ↔ applies check_4d444733aee1_30 e cs :=
  matches_iff check_4d444733aee1_30 e cs
example : tests check_4d444733aee1_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
