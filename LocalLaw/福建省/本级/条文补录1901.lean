import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第二十条（节选）　支持企业扩大对21世纪海上丝绸之路沿线国家和地区的投资，在产业合作、基地建设、融资保障、外汇管理等方面创新机制，完善境外投资合作的管理和服务，建立风险预警和应急处置机制。
政策表述与事项
-/
def check_8238a70eabf2_20 : Rule := ⟨"", [.support], .none, "企业扩大对21世纪海上丝绸之路沿线国家和地区的投资，在产业合作、基地建设、融资保障、外汇管理等方面创新机制，完善境外投资合作的管理和服务，建立风险预警和应急处置机制"⟩
theorem rule_8238a70eabf2_20 (e : Evidence) (cs : List Claim) :
    review check_8238a70eabf2_20 e cs = .matchesText ↔ applies check_8238a70eabf2_20 e cs :=
  matches_iff check_8238a70eabf2_20 e cs
example : tests check_8238a70eabf2_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第二十七条（节选）　支持企业在区内建立整合物流、贸易、结算等功能的营运中心，发展总部经济和转口贸易。
政策表述与事项
-/
def check_8238a70eabf2_27 : Rule := ⟨"", [.support], .none, "企业在区内建立整合物流、贸易、结算等功能的营运中心，发展总部经济和转口贸易"⟩
theorem rule_8238a70eabf2_27 (e : Evidence) (cs : List Claim) :
    review check_8238a70eabf2_27 e cs = .matchesText ↔ applies check_8238a70eabf2_27 e cs :=
  matches_iff check_8238a70eabf2_27 e cs
example : tests check_8238a70eabf2_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第三十条（节选）　支持金融机构按照有关规定，为跨境电子商务提供跨境本外币支付结算服务。
政策表述与事项
-/
def check_8238a70eabf2_30 : Rule := ⟨"", [.support], .none, "金融机构按照有关规定，为跨境电子商务提供跨境本外币支付结算服务"⟩
theorem rule_8238a70eabf2_30 (e : Evidence) (cs : List Claim) :
    review check_8238a70eabf2_30 e cs = .matchesText ↔ applies check_8238a70eabf2_30 e cs :=
  matches_iff check_8238a70eabf2_30 e cs
example : tests check_8238a70eabf2_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第三十四条（节选）　支持在区内建立金融交易和服务平台，提供登记、托管、交易和清算等服务。
政策表述与事项
-/
def check_8238a70eabf2_34 : Rule := ⟨"", [.support], .none, "在区内建立金融交易和服务平台，提供登记、托管、交易和清算等服务"⟩
theorem rule_8238a70eabf2_34 (e : Evidence) (cs : List Claim) :
    review check_8238a70eabf2_34 e cs = .matchesText ↔ applies check_8238a70eabf2_34 e cs :=
  matches_iff check_8238a70eabf2_34 e cs
example : tests check_8238a70eabf2_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第五十五条（节选）　鼓励境外人力资源服务机构参与区内人才开发，提供市场化、专业化、个性化和多样化的服务。
政策表述与事项
-/
def check_8238a70eabf2_55 : Rule := ⟨"", [.encourage], .none, "境外人力资源服务机构参与区内人才开发，提供市场化、专业化、个性化和多样化的服务"⟩
theorem rule_8238a70eabf2_55 (e : Evidence) (cs : List Claim) :
    review check_8238a70eabf2_55 e cs = .matchesText ↔ applies check_8238a70eabf2_55 e cs :=
  matches_iff check_8238a70eabf2_55 e cs
example : tests check_8238a70eabf2_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第六十四条（节选）　支持专业调解机构借鉴国际先进规则，完善调解制度，及时合理地化解各类纠纷。
政策表述与事项
-/
def check_8238a70eabf2_64 : Rule := ⟨"", [.support], .none, "专业调解机构借鉴国际先进规则，完善调解制度，及时合理地化解各类纠纷"⟩
theorem rule_8238a70eabf2_64 (e : Evidence) (cs : List Claim) :
    review check_8238a70eabf2_64 e cs = .matchesText ↔ applies check_8238a70eabf2_64 e cs :=
  matches_iff check_8238a70eabf2_64 e cs
example : tests check_8238a70eabf2_64 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第十条（节选）　倡导家庭成员与老年人共同生活或者就近居住。
政策表述与事项
-/
def check_d74f3835b931_10 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_d74f3835b931_10 (e : Evidence) (cs : List Claim) :
    review check_d74f3835b931_10 e cs = .matchesText ↔ applies check_d74f3835b931_10 e cs :=
  matches_iff check_d74f3835b931_10 e cs
example : tests check_d74f3835b931_10 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第三十三条（节选）　鼓励和支持有条件的高等院校、中等职业学校以及技工学校开设养老服务相关专业或者课程，培养居家养老服务人才。
政策表述与资格
-/
def check_d74f3835b931_33 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "高等院校、中等职业学校以及技工学校开设养老服务相关专业或者课程，培养居家养老服务人才"⟩
theorem rule_d74f3835b931_33 (e : Evidence) (cs : List Claim) :
    review check_d74f3835b931_33 e cs = .matchesText ↔ applies check_d74f3835b931_33 e cs :=
  matches_iff check_d74f3835b931_33 e cs
example : tests check_d74f3835b931_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第三十四条（节选）　倡导国家机关工作人员和企业事业单位职工、在校学生参加居家养老志愿服务活动。
政策表述与事项
-/
def check_d74f3835b931_34 : Rule := ⟨"", [.advocate], .none, "国家机关工作人员和企业事业单位职工、在校学生参加居家养老志愿服务活动"⟩
theorem rule_d74f3835b931_34 (e : Evidence) (cs : List Claim) :
    review check_d74f3835b931_34 e cs = .matchesText ↔ applies check_d74f3835b931_34 e cs :=
  matches_iff check_d74f3835b931_34 e cs
example : tests check_d74f3835b931_34 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第十三条（节选）　鼓励和支持高等院校、科研机构与企业事业单位开展多渠道、多形式的合作，促进专利的开发与运用。
政策表述与事项
-/
def check_cb3d125c8f0f_13 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构与企业事业单位开展多渠道、多形式的合作，促进专利的开发与运用"⟩
theorem rule_cb3d125c8f0f_13 (e : Evidence) (cs : List Claim) :
    review check_cb3d125c8f0f_13 e cs = .matchesText ↔ applies check_cb3d125c8f0f_13 e cs :=
  matches_iff check_cb3d125c8f0f_13 e cs
example : tests check_cb3d125c8f0f_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第十七条（节选）　鼓励被授予专利权的单位实行产权激励，采取股权、期权、分红等方式，使发明人或者设计人合理分享创新收益。
政策表述与事项
-/
def check_cb3d125c8f0f_17 : Rule := ⟨"", [.encourage], .none, "被授予专利权的单位实行产权激励，采取股权、期权、分红等方式，使发明人或者设计人合理分享创新收益"⟩
theorem rule_cb3d125c8f0f_17 (e : Evidence) (cs : List Claim) :
    review check_cb3d125c8f0f_17 e cs = .matchesText ↔ applies check_cb3d125c8f0f_17 e cs :=
  matches_iff check_cb3d125c8f0f_17 e cs
example : tests check_cb3d125c8f0f_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第七条（节选）　鼓励、支持和引导各类组织和个人参与服务乡村振兴，对做出显著成绩的单位和个人，依照有关规定给予表彰奖励。
政策表述与事项
-/
def check_08a28d5b3716_7 : Rule := ⟨"", [.encourage, .support, .guide], .none, "各类组织和个人参与服务乡村振兴，对做出显著成绩的单位和个人，依照有关规定给予表彰奖励"⟩
theorem rule_08a28d5b3716_7 (e : Evidence) (cs : List Claim) :
    review check_08a28d5b3716_7 e cs = .matchesText ↔ applies check_08a28d5b3716_7 e cs :=
  matches_iff check_08a28d5b3716_7 e cs
example : tests check_08a28d5b3716_7 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第五十二条（节选）　支持农村信息通信基础设施建设，推进农村新一代移动通信网络、农业物联网等新型数字基础设施建设，提升乡村光纤网络、移动网络、高清数字电视网建设水平和覆盖质量，加快农村交通、电力、水利等传统基础设施的智能化转型。
政策表述与事项
-/
def check_08a28d5b3716_52 : Rule := ⟨"", [.support], .none, "农村信息通信基础设施建设，推进农村新一代移动通信网络、农业物联网等新型数字基础设施建设，提升乡村光纤网络、移动网络、高清数字电视网建设水平和覆盖质量，加快农村交通、电力、水利等传统基础设施的智能化转型"⟩
theorem rule_08a28d5b3716_52 (e : Evidence) (cs : List Claim) :
    review check_08a28d5b3716_52 e cs = .matchesText ↔ applies check_08a28d5b3716_52 e cs :=
  matches_iff check_08a28d5b3716_52 e cs
example : tests check_08a28d5b3716_52 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第十二条（节选）　支持有条件的地区在各类园区建立人力资源服务联络平台，开展需求监测、用工保障、人才引进等服务。
政策表述与资格
-/
def check_863a85107256_12 : Rule := ⟨"", [.support], .qualification "有条件的", "地区在各类园区建立人力资源服务联络平台，开展需求监测、用工保障、人才引进等服务"⟩
theorem rule_863a85107256_12 (e : Evidence) (cs : List Claim) :
    review check_863a85107256_12 e cs = .matchesText ↔ applies check_863a85107256_12 e cs :=
  matches_iff check_863a85107256_12 e cs
example : tests check_863a85107256_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第十五条（节选）　鼓励和支持依托行业协会、高等学校、中等职业学校、技工院校、大型人力资源服务机构、产业园等，建立人力资源服务培训基地和实训基地，依法开展技术技能人才培训培育。
政策表述与事项
-/
def check_863a85107256_15 : Rule := ⟨"", [.encourage, .support], .none, "依托行业协会、高等学校、中等职业学校、技工院校、大型人力资源服务机构、产业园等，建立人力资源服务培训基地和实训基地，依法开展技术技能人才培训培育"⟩
theorem rule_863a85107256_15 (e : Evidence) (cs : List Claim) :
    review check_863a85107256_15 e cs = .matchesText ↔ applies check_863a85107256_15 e cs :=
  matches_iff check_863a85107256_15 e cs
example : tests check_863a85107256_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第二十条（节选）　鼓励和支持人力资源服务机构为新就业形态劳动者提供人力资源服务，促进互联网平台企业、具备合法经营资质的用工合作企业与新就业形态劳动者群体有效对接。
政策表述与事项
-/
def check_863a85107256_20 : Rule := ⟨"", [.encourage, .support], .none, "人力资源服务机构为新就业形态劳动者提供人力资源服务，促进互联网平台企业、具备合法经营资质的用工合作企业与新就业形态劳动者群体有效对接"⟩
theorem rule_863a85107256_20 (e : Evidence) (cs : List Claim) :
    review check_863a85107256_20 e cs = .matchesText ↔ applies check_863a85107256_20 e cs :=
  matches_iff check_863a85107256_20 e cs
example : tests check_863a85107256_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第二十三条（节选）　支持有条件的人力资源服务机构与台湾地区相关行业协会合作，面向台湾地区技能人员开展职业技能等级认定等便捷服务。
政策表述与资格
-/
def check_863a85107256_23 : Rule := ⟨"", [.support], .qualification "有条件的", "人力资源服务机构与台湾地区相关行业协会合作，面向台湾地区技能人员开展职业技能等级认定等便捷服务"⟩
theorem rule_863a85107256_23 (e : Evidence) (cs : List Claim) :
    review check_863a85107256_23 e cs = .matchesText ↔ applies check_863a85107256_23 e cs :=
  matches_iff check_863a85107256_23 e cs
example : tests check_863a85107256_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第四十五条（节选）　支持人力资源服务机构实施管理、技术、产品和服务创新，应用大数据、人工智能、云计算等新技术，为用人单位和求职者提供个性化服务。
政策表述与事项
-/
def check_863a85107256_45 : Rule := ⟨"", [.support], .none, "人力资源服务机构实施管理、技术、产品和服务创新，应用大数据、人工智能、云计算等新技术，为用人单位和求职者提供个性化服务"⟩
theorem rule_863a85107256_45 (e : Evidence) (cs : List Claim) :
    review check_863a85107256_45 e cs = .matchesText ↔ applies check_863a85107256_45 e cs :=
  matches_iff check_863a85107256_45 e cs
example : tests check_863a85107256_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第二十三条（节选）　鼓励利用传统风貌建筑展示地方特色文化，开设博物馆、陈列馆、纪念馆、传统作坊或者开办民宿等服务性经营活动，实现活化利用。
政策表述与事项
-/
def check_541ff0189d65_23 : Rule := ⟨"", [.encourage], .none, "利用传统风貌建筑展示地方特色文化，开设博物馆、陈列馆、纪念馆、传统作坊或者开办民宿等服务性经营活动，实现活化利用"⟩
theorem rule_541ff0189d65_23 (e : Evidence) (cs : List Claim) :
    review check_541ff0189d65_23 e cs = .matchesText ↔ applies check_541ff0189d65_23 e cs :=
  matches_iff check_541ff0189d65_23 e cs
example : tests check_541ff0189d65_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第二十五条（节选）　鼓励原住居民依据保护要求在原址居住，延续传承原有生产生活方式，从事当地特色产业的生产经营等相关活动。
政策表述与事项
-/
def check_541ff0189d65_25 : Rule := ⟨"", [.encourage], .none, "原住居民依据保护要求在原址居住，延续传承原有生产生活方式，从事当地特色产业的生产经营等相关活动"⟩
theorem rule_541ff0189d65_25 (e : Evidence) (cs : List Claim) :
    review check_541ff0189d65_25 e cs = .matchesText ↔ applies check_541ff0189d65_25 e cs :=
  matches_iff check_541ff0189d65_25 e cs
example : tests check_541ff0189d65_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第二十九条（节选）　鼓励发掘、收集、整理、宣传和利用与传统风貌建筑有关的历史事件、典故传说和传统艺术、民俗等非物质文化遗产，传承和弘扬优秀传统文化。
政策表述与事项
-/
def check_541ff0189d65_29 : Rule := ⟨"", [.encourage], .none, "发掘、收集、整理、宣传和利用与传统风貌建筑有关的历史事件、典故传说和传统艺术、民俗等非物质文化遗产，传承和弘扬优秀传统文化"⟩
theorem rule_541ff0189d65_29 (e : Evidence) (cs : List Claim) :
    review check_541ff0189d65_29 e cs = .matchesText ↔ applies check_541ff0189d65_29 e cs :=
  matches_iff check_541ff0189d65_29 e cs
example : tests check_541ff0189d65_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第三十五条（节选）　鼓励和支持高等院校、中等职业学校开设传统风貌建筑维护、修缮相关专业，培养专业技术人才。
政策表述与事项
-/
def check_541ff0189d65_35 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、中等职业学校开设传统风貌建筑维护、修缮相关专业，培养专业技术人才"⟩
theorem rule_541ff0189d65_35 (e : Evidence) (cs : List Claim) :
    review check_541ff0189d65_35 e cs = .matchesText ↔ applies check_541ff0189d65_35 e cs :=
  matches_iff check_541ff0189d65_35 e cs
example : tests check_541ff0189d65_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文节选
第十五条（节选）　鼓励金融机构在本省探索开展共通标准融资增信业务，将共通标准制定、修订、实施情况纳入企业融资信用评估，提升企业融资便利度。
政策表述与事项
-/
def check_2447ad7fab9c_15 : Rule := ⟨"", [.encourage], .none, "金融机构在本省探索开展共通标准融资增信业务，将共通标准制定、修订、实施情况纳入企业融资信用评估，提升企业融资便利度"⟩
theorem rule_2447ad7fab9c_15 (e : Evidence) (cs : List Claim) :
    review check_2447ad7fab9c_15 e cs = .matchesText ↔ applies check_2447ad7fab9c_15 e cs :=
  matches_iff check_2447ad7fab9c_15 e cs
example : tests check_2447ad7fab9c_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第二十二条（节选）　鼓励保险机构开发为中小企业服务的保险产品，推广信用保险和贷款保证保险等新型险种，为中小企业创业发展提供风险保障。
政策表述与事项
-/
def check_26a4d8af53d9_22 : Rule := ⟨"", [.encourage], .none, "保险机构开发为中小企业服务的保险产品，推广信用保险和贷款保证保险等新型险种，为中小企业创业发展提供风险保障"⟩
theorem rule_26a4d8af53d9_22 (e : Evidence) (cs : List Claim) :
    review check_26a4d8af53d9_22 e cs = .matchesText ↔ applies check_26a4d8af53d9_22 e cs :=
  matches_iff check_26a4d8af53d9_22 e cs
example : tests check_26a4d8af53d9_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第四十八条（节选）　鼓励社会力量建立各类综合或者专业的服务机构，推动中介服务市场发展。
政策表述与事项
-/
def check_26a4d8af53d9_48 : Rule := ⟨"", [.encourage], .none, "社会力量建立各类综合或者专业的服务机构，推动中介服务市场发展"⟩
theorem rule_26a4d8af53d9_48 (e : Evidence) (cs : List Claim) :
    review check_26a4d8af53d9_48 e cs = .matchesText ↔ applies check_26a4d8af53d9_48 e cs :=
  matches_iff check_26a4d8af53d9_48 e cs
example : tests check_26a4d8af53d9_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进现代物流业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f910b239bc
原文节选
第二十四条（节选）　鼓励、支持闽台物流行业协会、物流企业和教育科研机构加强沟通交流，建立联系协商机制,在物流标准化建设、科技研发、教育培训、人才交流等方面开展合作。
政策表述与事项
-/
def check_63bd457f2811_24 : Rule := ⟨"", [.encourage, .support], .none, "闽台物流行业协会、物流企业和教育科研机构加强沟通交流，建立联系协商机制,在物流标准化建设、科技研发、教育培训、人才交流等方面开展合作"⟩
theorem rule_63bd457f2811_24 (e : Evidence) (cs : List Claim) :
    review check_63bd457f2811_24 e cs = .matchesText ↔ applies check_63bd457f2811_24 e cs :=
  matches_iff check_63bd457f2811_24 e cs
example : tests check_63bd457f2811_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第十七条（节选）　鼓励各类企业建立技术开发机构和采取各种措施，加强技术研究开发和实施科技成果转化。
政策表述与事项
-/
def check_36b1793e431f_17 : Rule := ⟨"", [.encourage], .none, "各类企业建立技术开发机构和采取各种措施，加强技术研究开发和实施科技成果转化"⟩
theorem rule_36b1793e431f_17 (e : Evidence) (cs : List Claim) :
    review check_36b1793e431f_17 e cs = .matchesText ↔ applies check_36b1793e431f_17 e cs :=
  matches_iff check_36b1793e431f_17 e cs
example : tests check_36b1793e431f_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第三十一条（节选）　鼓励境内外科技成果转化专业服务机构在本省设立分支机构，集聚转化人才，开展转化合作。
政策表述与事项
-/
def check_36b1793e431f_31 : Rule := ⟨"", [.encourage], .none, "境内外科技成果转化专业服务机构在本省设立分支机构，集聚转化人才，开展转化合作"⟩
theorem rule_36b1793e431f_31 (e : Evidence) (cs : List Claim) :
    review check_36b1793e431f_31 e cs = .matchesText ↔ applies check_36b1793e431f_31 e cs :=
  matches_iff check_36b1793e431f_31 e cs
example : tests check_36b1793e431f_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第三十四条（节选）　鼓励和支持保险机构开发符合科技成果转化特点的保险品种，为科技成果转化提供保险服务。
政策表述与事项
-/
def check_36b1793e431f_34 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发符合科技成果转化特点的保险品种，为科技成果转化提供保险服务"⟩
theorem rule_36b1793e431f_34 (e : Evidence) (cs : List Claim) :
    review check_36b1793e431f_34 e cs = .matchesText ↔ applies check_36b1793e431f_34 e cs :=
  matches_iff check_36b1793e431f_34 e cs
example : tests check_36b1793e431f_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第二十条（节选）　支持茶叶企业和教学、科研机构设立茶叶科技研发、推广机构，开展茶树优良品种选育以及茶叶高产优质栽培、精深加工、安全生产等技术的研发和推广。
政策表述与事项
-/
def check_f3dcf22360fa_20 : Rule := ⟨"", [.support], .none, "茶叶企业和教学、科研机构设立茶叶科技研发、推广机构，开展茶树优良品种选育以及茶叶高产优质栽培、精深加工、安全生产等技术的研发和推广"⟩
theorem rule_f3dcf22360fa_20 (e : Evidence) (cs : List Claim) :
    review check_f3dcf22360fa_20 e cs = .matchesText ↔ applies check_f3dcf22360fa_20 e cs :=
  matches_iff check_f3dcf22360fa_20 e cs
example : tests check_f3dcf22360fa_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第二十四条（节选）　鼓励茶叶品牌建设，争创各级各类名牌产品。
政策表述与事项
-/
def check_f3dcf22360fa_24 : Rule := ⟨"", [.encourage], .none, "茶叶品牌建设，争创各级各类名牌产品"⟩
theorem rule_f3dcf22360fa_24 (e : Evidence) (cs : List Claim) :
    review check_f3dcf22360fa_24 e cs = .matchesText ↔ applies check_f3dcf22360fa_24 e cs :=
  matches_iff check_f3dcf22360fa_24 e cs
example : tests check_f3dcf22360fa_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第二十五条（节选）　鼓励茶叶生产企业、茶叶专业合作社和茶叶行业协会等对具有特定自然生态环境和历史人文因素的茶叶，申请茶叶地理标志保护。
政策表述与事项
-/
def check_f3dcf22360fa_25 : Rule := ⟨"", [.encourage], .none, "茶叶生产企业、茶叶专业合作社和茶叶行业协会等对具有特定自然生态环境和历史人文因素的茶叶，申请茶叶地理标志保护"⟩
theorem rule_f3dcf22360fa_25 (e : Evidence) (cs : List Claim) :
    review check_f3dcf22360fa_25 e cs = .matchesText ↔ applies check_f3dcf22360fa_25 e cs :=
  matches_iff check_f3dcf22360fa_25 e cs
example : tests check_f3dcf22360fa_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第十六条（节选）　鼓励开展闽台农业知识产权领域的合作与交流，依法保护知识产权。
政策表述与事项
-/
def check_ef0f175013c2_16 : Rule := ⟨"", [.encourage], .none, "开展闽台农业知识产权领域的合作与交流，依法保护知识产权"⟩
theorem rule_ef0f175013c2_16 (e : Evidence) (cs : List Claim) :
    review check_ef0f175013c2_16 e cs = .matchesText ↔ applies check_ef0f175013c2_16 e cs :=
  matches_iff check_ef0f175013c2_16 e cs
example : tests check_ef0f175013c2_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第二十五条（节选）　鼓励金融机构开发、创新适合闽台农业合作项目的金融产品和服务，增加对闽台农业合作项目的信贷投入。
政策表述与事项
-/
def check_ef0f175013c2_25 : Rule := ⟨"", [.encourage], .none, "金融机构开发、创新适合闽台农业合作项目的金融产品和服务，增加对闽台农业合作项目的信贷投入"⟩
theorem rule_ef0f175013c2_25 (e : Evidence) (cs : List Claim) :
    review check_ef0f175013c2_25 e cs = .matchesText ↔ applies check_ef0f175013c2_25 e cs :=
  matches_iff check_ef0f175013c2_25 e cs
example : tests check_ef0f175013c2_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第七条（节选）　鼓励台湾地区的组织、个人与大陆的企业、学校、科研机构等组织合作，在本省设立闽台职业教育合作办学机构、职业技能培训机构。
政策表述与事项
-/
def check_52a10519b3e4_7 : Rule := ⟨"", [.encourage], .none, "台湾地区的组织、个人与大陆的企业、学校、科研机构等组织合作，在本省设立闽台职业教育合作办学机构、职业技能培训机构"⟩
theorem rule_52a10519b3e4_7 (e : Evidence) (cs : List Claim) :
    review check_52a10519b3e4_7 e cs = .matchesText ↔ applies check_52a10519b3e4_7 e cs :=
  matches_iff check_52a10519b3e4_7 e cs
example : tests check_52a10519b3e4_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第十条（节选）　鼓励台湾同胞投资企业设立职业教育办学机构、职业技能培训机构，引进台湾地区职业教育的办学模式和专业课程、教材，培养符合本行业、企业发展需求的技术技能人才。
政策表述与事项
-/
def check_52a10519b3e4_10 : Rule := ⟨"", [.encourage], .none, "台湾同胞投资企业设立职业教育办学机构、职业技能培训机构，引进台湾地区职业教育的办学模式和专业课程、教材，培养符合本行业、企业发展需求的技术技能人才"⟩
theorem rule_52a10519b3e4_10 (e : Evidence) (cs : List Claim) :
    review check_52a10519b3e4_10 e cs = .matchesText ↔ applies check_52a10519b3e4_10 e cs :=
  matches_iff check_52a10519b3e4_10 e cs
example : tests check_52a10519b3e4_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第十八条（节选）　鼓励金融机构开发、创新适合闽台职业教育合作项目的金融产品，为闽台职业教育合作提供服务。
政策表述与事项
-/
def check_52a10519b3e4_18 : Rule := ⟨"", [.encourage], .none, "金融机构开发、创新适合闽台职业教育合作项目的金融产品，为闽台职业教育合作提供服务"⟩
theorem rule_52a10519b3e4_18 (e : Evidence) (cs : List Claim) :
    review check_52a10519b3e4_18 e cs = .matchesText ↔ applies check_52a10519b3e4_18 e cs :=
  matches_iff check_52a10519b3e4_18 e cs
example : tests check_52a10519b3e4_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第八条（节选）　鼓励社会力量参与全民健身志愿服务，对全民健身事业进行捐赠或者赞助，投资建设全民健身设施，举办全民健身活动，为全民健身提供产品和服务。
政策表述与事项
-/
def check_5c63d7728e3c_8 : Rule := ⟨"", [.encourage], .none, "社会力量参与全民健身志愿服务，对全民健身事业进行捐赠或者赞助，投资建设全民健身设施，举办全民健身活动，为全民健身提供产品和服务"⟩
theorem rule_5c63d7728e3c_8 (e : Evidence) (cs : List Claim) :
    review check_5c63d7728e3c_8 e cs = .matchesText ↔ applies check_5c63d7728e3c_8 e cs :=
  matches_iff check_5c63d7728e3c_8 e cs
example : tests check_5c63d7728e3c_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第二十四条（节选）　支持依法利用林业生产用地建设森林步道、登山步道等全民健身设施，利用山地、森林、河流等自然资源建设特色体育公园，在河道湖泊沿岸、滩地等地建设健身步道。
政策表述与事项
-/
def check_5c63d7728e3c_24 : Rule := ⟨"", [.support], .none, "依法利用林业生产用地建设森林步道、登山步道等全民健身设施，利用山地、森林、河流等自然资源建设特色体育公园，在河道湖泊沿岸、滩地等地建设健身步道"⟩
theorem rule_5c63d7728e3c_24 (e : Evidence) (cs : List Claim) :
    review check_5c63d7728e3c_24 e cs = .matchesText ↔ applies check_5c63d7728e3c_24 e cs :=
  matches_iff check_5c63d7728e3c_24 e cs
example : tests check_5c63d7728e3c_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第十条（节选）　鼓励发挥宗亲乡亲、祖地文化优势，开展闽台公共文化服务领域交流合作，拓展交流合作的形式、渠道和内容，共同守护、传承、弘扬中华优秀传统文化。
政策表述与事项
-/
def check_21e41f5ac9d3_10 : Rule := ⟨"", [.encourage], .none, "发挥宗亲乡亲、祖地文化优势，开展闽台公共文化服务领域交流合作，拓展交流合作的形式、渠道和内容，共同守护、传承、弘扬中华优秀传统文化"⟩
theorem rule_21e41f5ac9d3_10 (e : Evidence) (cs : List Claim) :
    review check_21e41f5ac9d3_10 e cs = .matchesText ↔ applies check_21e41f5ac9d3_10 e cs :=
  matches_iff check_21e41f5ac9d3_10 e cs
example : tests check_21e41f5ac9d3_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第十五条（节选）　鼓励在老旧小区更新改造中，依法利用现有房屋和公共空间补充配套公共文化设施。
政策表述与事项
-/
def check_21e41f5ac9d3_15 : Rule := ⟨"", [.encourage], .none, "在老旧小区更新改造中，依法利用现有房屋和公共空间补充配套公共文化设施"⟩
theorem rule_21e41f5ac9d3_15 (e : Evidence) (cs : List Claim) :
    review check_21e41f5ac9d3_15 e cs = .matchesText ↔ applies check_21e41f5ac9d3_15 e cs :=
  matches_iff check_21e41f5ac9d3_15 e cs
example : tests check_21e41f5ac9d3_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第二十九条（节选）　鼓励和支持具有地域特色的优秀公共文化产品生产和活动开展，发挥闽都文化、闽南文化、客家文化等的积极作用，打造福建特色文艺精品和文化品牌。
政策表述与事项
-/
def check_21e41f5ac9d3_29 : Rule := ⟨"", [.encourage, .support], .none, "具有地域特色的优秀公共文化产品生产和活动开展，发挥闽都文化、闽南文化、客家文化等的积极作用，打造福建特色文艺精品和文化品牌"⟩
theorem rule_21e41f5ac9d3_29 (e : Evidence) (cs : List Claim) :
    review check_21e41f5ac9d3_29 e cs = .matchesText ↔ applies check_21e41f5ac9d3_29 e cs :=
  matches_iff check_21e41f5ac9d3_29 e cs
example : tests check_21e41f5ac9d3_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第三十三条（节选）　鼓励和支持公共文化设施管理单位根据老年人、残疾人等特殊群体的特点与需求，提供大字阅读设备、有声图书、盲文书籍、手语、无障碍广电视听节目等适老化、无障碍服务。
政策表述与事项
-/
def check_21e41f5ac9d3_33 : Rule := ⟨"", [.encourage, .support], .none, "公共文化设施管理单位根据老年人、残疾人等特殊群体的特点与需求，提供大字阅读设备、有声图书、盲文书籍、手语、无障碍广电视听节目等适老化、无障碍服务"⟩
theorem rule_21e41f5ac9d3_33 (e : Evidence) (cs : List Claim) :
    review check_21e41f5ac9d3_33 e cs = .matchesText ↔ applies check_21e41f5ac9d3_33 e cs :=
  matches_iff check_21e41f5ac9d3_33 e cs
example : tests check_21e41f5ac9d3_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第三十六条（节选）　鼓励和支持国家机关、学校以及其他企业事业单位在确保正常工作、教学、生产秩序的前提下，将其文化体育设施向公众开放，并向社会公布服务内容、开放时间、开放区域、咨询电话。
政策表述与事项
-/
def check_21e41f5ac9d3_36 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、学校以及其他企业事业单位在确保正常工作、教学、生产秩序的前提下，将其文化体育设施向公众开放，并向社会公布服务内容、开放时间、开放区域、咨询电话"⟩
theorem rule_21e41f5ac9d3_36 (e : Evidence) (cs : List Claim) :
    review check_21e41f5ac9d3_36 e cs = .matchesText ↔ applies check_21e41f5ac9d3_36 e cs :=
  matches_iff check_21e41f5ac9d3_36 e cs
example : tests check_21e41f5ac9d3_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第四十四条（节选）　鼓励和支持公民、法人和其他组织通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品等方式，参与提供免费或者优惠的公共文化产品与服务。
政策表述与事项
-/
def check_21e41f5ac9d3_44 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品等方式，参与提供免费或者优惠的公共文化产品与服务"⟩
theorem rule_21e41f5ac9d3_44 (e : Evidence) (cs : List Claim) :
    review check_21e41f5ac9d3_44 e cs = .matchesText ↔ applies check_21e41f5ac9d3_44 e cs :=
  matches_iff check_21e41f5ac9d3_44 e cs
example : tests check_21e41f5ac9d3_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第四十七条（节选）　鼓励和支持公共文化设施管理单位与高等院校、科研院所、科技企业等合作开展技术研究，强化公共文化服务与科技融合示范，促进科技成果在公共文化服务领域的运用。
政策表述与事项
-/
def check_21e41f5ac9d3_47 : Rule := ⟨"", [.encourage, .support], .none, "公共文化设施管理单位与高等院校、科研院所、科技企业等合作开展技术研究，强化公共文化服务与科技融合示范，促进科技成果在公共文化服务领域的运用"⟩
theorem rule_21e41f5ac9d3_47 (e : Evidence) (cs : List Claim) :
    review check_21e41f5ac9d3_47 e cs = .matchesText ↔ applies check_21e41f5ac9d3_47 e cs :=
  matches_iff check_21e41f5ac9d3_47 e cs
example : tests check_21e41f5ac9d3_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第二十三条（节选）　鼓励发展各种经济成分、各种经营形式的农业机械服务组织，为农民和农业生产经营组织提供机耕、机播、排灌、植保、收割、烘干和农副产品贮藏、保鲜、加工、运输等服务。
政策表述与事项
-/
def check_258f51bbffcd_23 : Rule := ⟨"", [.encourage], .none, "发展各种经济成分、各种经营形式的农业机械服务组织，为农民和农业生产经营组织提供机耕、机播、排灌、植保、收割、烘干和农副产品贮藏、保鲜、加工、运输等服务"⟩
theorem rule_258f51bbffcd_23 (e : Evidence) (cs : List Claim) :
    review check_258f51bbffcd_23 e cs = .matchesText ↔ applies check_258f51bbffcd_23 e cs :=
  matches_iff check_258f51bbffcd_23 e cs
example : tests check_258f51bbffcd_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第七条（节选）　鼓励和支持农民专业合作社开展与其他国家和台湾地区有关组织的交流合作，借鉴管理经验，引进优良品种，学习先进技术，提升农民专业合作社发展水平。
政策表述与事项
-/
def check_a8884e08eb54_7 : Rule := ⟨"", [.encourage, .support], .none, "农民专业合作社开展与其他国家和台湾地区有关组织的交流合作，借鉴管理经验，引进优良品种，学习先进技术，提升农民专业合作社发展水平"⟩
theorem rule_a8884e08eb54_7 (e : Evidence) (cs : List Claim) :
    review check_a8884e08eb54_7 e cs = .matchesText ↔ applies check_a8884e08eb54_7 e cs :=
  matches_iff check_a8884e08eb54_7 e cs
example : tests check_a8884e08eb54_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第二十六条（节选）　鼓励有生产经营规模和出口能力的农民专业合作社，申请办理对外贸易经营者备案登记及出口食品生产企业备案，拓展境外市场。
政策表述与事项
-/
def check_a8884e08eb54_26 : Rule := ⟨"", [.encourage], .none, "有生产经营规模和出口能力的农民专业合作社，申请办理对外贸易经营者备案登记及出口食品生产企业备案，拓展境外市场"⟩
theorem rule_a8884e08eb54_26 (e : Evidence) (cs : List Claim) :
    review check_a8884e08eb54_26 e cs = .matchesText ↔ applies check_a8884e08eb54_26 e cs :=
  matches_iff check_a8884e08eb54_26 e cs
example : tests check_a8884e08eb54_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第二十七条（节选）　鼓励高等院校、中等职业技术学校和科研机构与农民专业合作社开展技术合作，依托农民专业合作社建立科研试验示范基地。
政策表述与事项
-/
def check_a8884e08eb54_27 : Rule := ⟨"", [.encourage], .none, "高等院校、中等职业技术学校和科研机构与农民专业合作社开展技术合作，依托农民专业合作社建立科研试验示范基地"⟩
theorem rule_a8884e08eb54_27 (e : Evidence) (cs : List Claim) :
    review check_a8884e08eb54_27 e cs = .matchesText ↔ applies check_a8884e08eb54_27 e cs :=
  matches_iff check_a8884e08eb54_27 e cs
example : tests check_a8884e08eb54_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第十九条（节选）　鼓励城市卫生机构对口支援农村，帮助农村卫生机构提高管理水平和服务能力。
政策表述与事项
-/
def check_476a402fd75c_19 : Rule := ⟨"", [.encourage], .none, "城市卫生机构对口支援农村，帮助农村卫生机构提高管理水平和服务能力"⟩
theorem rule_476a402fd75c_19 (e : Evidence) (cs : List Claim) :
    review check_476a402fd75c_19 e cs = .matchesText ↔ applies check_476a402fd75c_19 e cs :=
  matches_iff check_476a402fd75c_19 e cs
example : tests check_476a402fd75c_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第七条（节选）　支持、鼓励和引导华侨参与本省建设、通过捐资捐赠等方式兴办社会公益事业。
政策表述与事项
-/
def check_adcfa1acd905_7 : Rule := ⟨"", [.support, .encourage, .guide], .none, "华侨参与本省建设、通过捐资捐赠等方式兴办社会公益事业"⟩
theorem rule_adcfa1acd905_7 (e : Evidence) (cs : List Claim) :
    review check_adcfa1acd905_7 e cs = .matchesText ↔ applies check_adcfa1acd905_7 e cs :=
  matches_iff check_adcfa1acd905_7 e cs
example : tests check_adcfa1acd905_7 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第三十四条（节选）　鼓励和支持非物质文化遗产代表性项目的代表性传承人传徒、授艺，培养后继人才。
政策表述与事项
-/
def check_87beb5c038b7_34 : Rule := ⟨"", [.encourage, .support], .none, "非物质文化遗产代表性项目的代表性传承人传徒、授艺，培养后继人才"⟩
theorem rule_87beb5c038b7_34 (e : Evidence) (cs : List Claim) :
    review check_87beb5c038b7_34 e cs = .matchesText ↔ applies check_87beb5c038b7_34 e cs :=
  matches_iff check_87beb5c038b7_34 e cs
example : tests check_87beb5c038b7_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第三十五条（节选）　鼓励和支持对历史文化街区、名镇、名村和传统村落的历史文化资源进行合理利用，推动文化旅游、乡村旅游、传统手工业和相关文化产业发展。
政策表述与事项
-/
def check_87beb5c038b7_35 : Rule := ⟨"", [.encourage, .support], .none, "对历史文化街区、名镇、名村和传统村落的历史文化资源进行合理利用，推动文化旅游、乡村旅游、传统手工业和相关文化产业发展"⟩
theorem rule_87beb5c038b7_35 (e : Evidence) (cs : List Claim) :
    review check_87beb5c038b7_35 e cs = .matchesText ↔ applies check_87beb5c038b7_35 e cs :=
  matches_iff check_87beb5c038b7_35 e cs
example : tests check_87beb5c038b7_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第三十七条（节选）　鼓励建立志愿者服务队伍，开展历史文化名城、街区、名镇、名村和传统村落的宣传、研究和保护工作。
政策表述与事项
-/
def check_87beb5c038b7_37 : Rule := ⟨"", [.encourage], .none, "建立志愿者服务队伍，开展历史文化名城、街区、名镇、名村和传统村落的宣传、研究和保护工作"⟩
theorem rule_87beb5c038b7_37 (e : Evidence) (cs : List Claim) :
    review check_87beb5c038b7_37 e cs = .matchesText ↔ applies check_87beb5c038b7_37 e cs :=
  matches_iff check_87beb5c038b7_37 e cs
example : tests check_87beb5c038b7_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第九条（节选）　本省鼓励、支持反间谍工作领域的科学研究和技术创新，开发应用有助于提高反间谍工作水平的新技术、新设备；
政策表述与事项
-/
def check_d97fede34703_9 : Rule := ⟨"本省", [.encourage, .support], .none, "反间谍工作领域的科学研究和技术创新，开发应用有助于提高反间谍工作水平的新技术、新设备"⟩
theorem rule_d97fede34703_9 (e : Evidence) (cs : List Claim) :
    review check_d97fede34703_9 e cs = .matchesText ↔ applies check_d97fede34703_9 e cs :=
  matches_iff check_d97fede34703_9 e cs
example : tests check_d97fede34703_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第十六条（节选）　鼓励对农村低效利用的存量建设用地、历史遗留损毁采矿用地进行旧村复垦，作为补充耕地的重要途径。
政策表述与事项
-/
def check_a6764ba02342_16 : Rule := ⟨"", [.encourage], .none, "对农村低效利用的存量建设用地、历史遗留损毁采矿用地进行旧村复垦，作为补充耕地的重要途径"⟩
theorem rule_a6764ba02342_16 (e : Evidence) (cs : List Claim) :
    review check_a6764ba02342_16 e cs = .matchesText ↔ applies check_a6764ba02342_16 e cs :=
  matches_iff check_a6764ba02342_16 e cs
example : tests check_a6764ba02342_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第四十六条（节选）　鼓励绿化、景观环境和其他公共用水使用雨水和再生水，逐步减少使用自来水。
政策表述与事项
-/
def check_0188c5294eeb_46 : Rule := ⟨"", [.encourage], .none, "绿化、景观环境和其他公共用水使用雨水和再生水，逐步减少使用自来水"⟩
theorem rule_0188c5294eeb_46 (e : Evidence) (cs : List Claim) :
    review check_0188c5294eeb_46 e cs = .matchesText ↔ applies check_0188c5294eeb_46 e cs :=
  matches_iff check_0188c5294eeb_46 e cs
example : tests check_0188c5294eeb_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第七条（节选）　倡导全社会践行低碳绿色生活方式，减少生活垃圾产生。
政策表述与事项
-/
def check_d29a035b8004_7 : Rule := ⟨"", [.advocate], .none, "全社会践行低碳绿色生活方式，减少生活垃圾产生"⟩
theorem rule_d29a035b8004_7 (e : Evidence) (cs : List Claim) :
    review check_d29a035b8004_7 e cs = .matchesText ↔ applies check_d29a035b8004_7 e cs :=
  matches_iff check_d29a035b8004_7 e cs
example : tests check_d29a035b8004_7 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第八条（节选）　鼓励和支持开展生活垃圾处理的科技创新，促进生活垃圾减量化、资源化、无害化先进技术、工艺的研究开发与转化利用，提高生活垃圾资源化利用的科技水平。
政策表述与事项
-/
def check_d29a035b8004_8 : Rule := ⟨"", [.encourage, .support], .none, "开展生活垃圾处理的科技创新，促进生活垃圾减量化、资源化、无害化先进技术、工艺的研究开发与转化利用，提高生活垃圾资源化利用的科技水平"⟩
theorem rule_d29a035b8004_8 (e : Evidence) (cs : List Claim) :
    review check_d29a035b8004_8 e cs = .matchesText ↔ applies check_d29a035b8004_8 e cs :=
  matches_iff check_d29a035b8004_8 e cs
example : tests check_d29a035b8004_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第五十三条（节选）　鼓励单位和个人通过义务劳动、志愿服务等方式参与生活垃圾分类、回收利用、无害化处置工作，推动企业和社会组织开展生活垃圾分类服务。
政策表述与事项
-/
def check_d29a035b8004_53 : Rule := ⟨"", [.encourage], .none, "单位和个人通过义务劳动、志愿服务等方式参与生活垃圾分类、回收利用、无害化处置工作，推动企业和社会组织开展生活垃圾分类服务"⟩
theorem rule_d29a035b8004_53 (e : Evidence) (cs : List Claim) :
    review check_d29a035b8004_53 e cs = .matchesText ↔ applies check_d29a035b8004_53 e cs :=
  matches_iff check_d29a035b8004_53 e cs
example : tests check_d29a035b8004_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第三条（节选）　鼓励企业建立补充养老保险，提倡职工参加储蓄性养老保险。
政策表述与事项
-/
def check_ba140424a521_3 : Rule := ⟨"", [.encourage], .none, "企业建立补充养老保险，提倡职工参加储蓄性养老保险"⟩
theorem rule_ba140424a521_3 (e : Evidence) (cs : List Claim) :
    review check_ba140424a521_3 e cs = .matchesText ↔ applies check_ba140424a521_3 e cs :=
  matches_iff check_ba140424a521_3 e cs
example : tests check_ba140424a521_3 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第十九条（节选）　鼓励公益慈善类、城乡社区服务类等其他社会组织参与民间纠纷化解工作，自主调整社会关系。
政策表述与事项
-/
def check_9f21feb486e4_19 : Rule := ⟨"", [.encourage], .none, "公益慈善类、城乡社区服务类等其他社会组织参与民间纠纷化解工作，自主调整社会关系"⟩
theorem rule_9f21feb486e4_19 (e : Evidence) (cs : List Claim) :
    review check_9f21feb486e4_19 e cs = .matchesText ↔ applies check_9f21feb486e4_19 e cs :=
  matches_iff check_9f21feb486e4_19 e cs
example : tests check_9f21feb486e4_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第二十五条（节选）　鼓励商会、行业协会、民办非企业单位或者具有相应资质的专业机构设立商事调解组织，在投资、期货证券、保险、房地产、工程承包、技术转让、知识产权、国际贸易等领域开展商事纠纷化解服务。
政策表述与事项
-/
def check_9f21feb486e4_25 : Rule := ⟨"", [.encourage], .none, "商会、行业协会、民办非企业单位或者具有相应资质的专业机构设立商事调解组织，在投资、期货证券、保险、房地产、工程承包、技术转让、知识产权、国际贸易等领域开展商事纠纷化解服务"⟩
theorem rule_9f21feb486e4_25 (e : Evidence) (cs : List Claim) :
    review check_9f21feb486e4_25 e cs = .matchesText ↔ applies check_9f21feb486e4_25 e cs :=
  matches_iff check_9f21feb486e4_25 e cs
example : tests check_9f21feb486e4_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第二十四条（节选）　鼓励县级人民政府为见义勇为牺牲人员生前赡养、抚(扶)养的家属，或者因见义勇为伤残丧失劳动能力的人员购买相应的商业保险。
政策表述与事项
-/
def check_0f8ef197873c_24 : Rule := ⟨"", [.encourage], .none, "县级人民政府为见义勇为牺牲人员生前赡养、抚(扶)养的家属，或者因见义勇为伤残丧失劳动能力的人员购买相应的商业保险"⟩
theorem rule_0f8ef197873c_24 (e : Evidence) (cs : List Claim) :
    review check_0f8ef197873c_24 e cs = .matchesText ↔ applies check_0f8ef197873c_24 e cs :=
  matches_iff check_0f8ef197873c_24 e cs
example : tests check_0f8ef197873c_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第十四条（节选）　鼓励用人单位对符合法律、法规规定生育子女的夫妻，在子女三周岁以下期间，每年给予夫妻双方各十天育儿假。
政策表述与事项
-/
def check_6c1afcf18f76_14 : Rule := ⟨"", [.encourage], .none, "用人单位对符合法律、法规规定生育子女的夫妻，在子女三周岁以下期间，每年给予夫妻双方各十天育儿假"⟩
theorem rule_6c1afcf18f76_14 (e : Evidence) (cs : List Claim) :
    review check_6c1afcf18f76_14 e cs = .matchesText ↔ applies check_6c1afcf18f76_14 e cs :=
  matches_iff check_6c1afcf18f76_14 e cs
example : tests check_6c1afcf18f76_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第十七条（节选）　支持在女性劳动者相对集中的农（林、渔）场、非公有制经济组织、专业市场和新就业群体中建立妇女组织，组织形式根据实际灵活设置。
政策表述与事项
-/
def check_6b6067f62677_17 : Rule := ⟨"", [.support], .none, "在女性劳动者相对集中的农（林、渔）场、非公有制经济组织、专业市场和新就业群体中建立妇女组织，组织形式根据实际灵活设置"⟩
theorem rule_6b6067f62677_17 (e : Evidence) (cs : List Claim) :
    review check_6b6067f62677_17 e cs = .matchesText ↔ applies check_6b6067f62677_17 e cs :=
  matches_iff check_6b6067f62677_17 e cs
example : tests check_6b6067f62677_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第十九条（节选）　鼓励和支持在闽女台胞加入当地妇女组织，参与妇女权益保障工作；
政策表述与事项
-/
def check_6b6067f62677_19 : Rule := ⟨"", [.encourage, .support], .none, "在闽女台胞加入当地妇女组织，参与妇女权益保障工作"⟩
theorem rule_6b6067f62677_19 (e : Evidence) (cs : List Claim) :
    review check_6b6067f62677_19 e cs = .matchesText ↔ applies check_6b6067f62677_19 e cs :=
  matches_iff check_6b6067f62677_19 e cs
example : tests check_6b6067f62677_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第十一条（节选）　支持宗教团体、宗教院校、宗教活动场所和宗教教职人员在宗教文化方面与港澳台地区加强交流，增进同胞情感。
政策表述与事项
-/
def check_ac423f2b220e_11 : Rule := ⟨"", [.support], .none, "宗教团体、宗教院校、宗教活动场所和宗教教职人员在宗教文化方面与港澳台地区加强交流，增进同胞情感"⟩
theorem rule_ac423f2b220e_11 (e : Evidence) (cs : List Claim) :
    review check_ac423f2b220e_11 e cs = .matchesText ↔ applies check_ac423f2b220e_11 e cs :=
  matches_iff check_ac423f2b220e_11 e cs
example : tests check_ac423f2b220e_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第十三条（节选）　鼓励台湾同胞投资者依法在本省设立银行、保险、证券等金融机构或者参股本省金融机构，推动两岸区域性金融服务中心建设。
政策表述与事项
-/
def check_c72ec35c080a_13 : Rule := ⟨"", [.encourage], .none, "台湾同胞投资者依法在本省设立银行、保险、证券等金融机构或者参股本省金融机构，推动两岸区域性金融服务中心建设"⟩
theorem rule_c72ec35c080a_13 (e : Evidence) (cs : List Claim) :
    review check_c72ec35c080a_13 e cs = .matchesText ↔ applies check_c72ec35c080a_13 e cs :=
  matches_iff check_c72ec35c080a_13 e cs
example : tests check_c72ec35c080a_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第六条（节选）　鼓励和支持残疾人参与国家政治生活，保障残疾人的选举权和被选举权。
政策表述与事项
-/
def check_1b7ae0a399a8_6 : Rule := ⟨"", [.encourage, .support], .none, "残疾人参与国家政治生活，保障残疾人的选举权和被选举权"⟩
theorem rule_1b7ae0a399a8_6 (e : Evidence) (cs : List Claim) :
    review check_1b7ae0a399a8_6 e cs = .matchesText ↔ applies check_1b7ae0a399a8_6 e cs :=
  matches_iff check_1b7ae0a399a8_6 e cs
example : tests check_1b7ae0a399a8_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第十一条（节选）　鼓励社会组织和个人为残疾人提供捐助和服务，积极参与各种扶残助残志愿活动，建立健全志愿者扶残助残机制，促进扶残助残志愿服务和管理工作规范化、制度化。
政策表述与事项
-/
def check_1b7ae0a399a8_11 : Rule := ⟨"", [.encourage], .none, "社会组织和个人为残疾人提供捐助和服务，积极参与各种扶残助残志愿活动，建立健全志愿者扶残助残机制，促进扶残助残志愿服务和管理工作规范化、制度化"⟩
theorem rule_1b7ae0a399a8_11 (e : Evidence) (cs : List Claim) :
    review check_1b7ae0a399a8_11 e cs = .matchesText ↔ applies check_1b7ae0a399a8_11 e cs :=
  matches_iff check_1b7ae0a399a8_11 e cs
example : tests check_1b7ae0a399a8_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第四十八条（节选）　鼓励建立消费者权益保护公益诉讼赔偿金管理制度，依法管理和使用公益诉讼赔偿金。
政策表述与事项
-/
def check_daa5c4dc28a9_48 : Rule := ⟨"", [.encourage], .none, "建立消费者权益保护公益诉讼赔偿金管理制度，依法管理和使用公益诉讼赔偿金"⟩
theorem rule_daa5c4dc28a9_48 (e : Evidence) (cs : List Claim) :
    review check_daa5c4dc28a9_48 e cs = .matchesText ↔ applies check_daa5c4dc28a9_48 e cs :=
  matches_iff check_daa5c4dc28a9_48 e cs
example : tests check_daa5c4dc28a9_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第四十九条（节选）　鼓励支持消费者权益保护委员会加强与台湾地区消费者权益保护组织的联系，促进闽台消费维权协作，优化闽台消费者权益保护环境。
政策表述与事项
-/
def check_daa5c4dc28a9_49 : Rule := ⟨"", [.encourage, .support], .none, "消费者权益保护委员会加强与台湾地区消费者权益保护组织的联系，促进闽台消费维权协作，优化闽台消费者权益保护环境"⟩
theorem rule_daa5c4dc28a9_49 (e : Evidence) (cs : List Claim) :
    review check_daa5c4dc28a9_49 e cs = .matchesText ↔ applies check_daa5c4dc28a9_49 e cs :=
  matches_iff check_daa5c4dc28a9_49 e cs
example : tests check_daa5c4dc28a9_49 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第九条（节选）　鼓励单位和个人充分利用适于养殖并符合规划的海域和内陆水域发展养殖业，选育、培育和推广水产优良品种，发展深远海养殖，建设海洋牧场，推广生态养殖。
政策表述与事项
-/
def check_8324ad2d5752_9 : Rule := ⟨"", [.encourage], .none, "单位和个人充分利用适于养殖并符合规划的海域和内陆水域发展养殖业，选育、培育和推广水产优良品种，发展深远海养殖，建设海洋牧场，推广生态养殖"⟩
theorem rule_8324ad2d5752_9 (e : Evidence) (cs : List Claim) :
    review check_8324ad2d5752_9 e cs = .matchesText ↔ applies check_8324ad2d5752_9 e cs :=
  matches_iff check_8324ad2d5752_9 e cs
example : tests check_8324ad2d5752_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第二十八条（节选）　支持人民检察院对破坏野生动物资源的行为依法提起公益诉讼，维护社会公共利益。
政策表述与事项
-/
def check_428e7be28098_28 : Rule := ⟨"", [.support], .none, "人民检察院对破坏野生动物资源的行为依法提起公益诉讼，维护社会公共利益"⟩
theorem rule_428e7be28098_28 (e : Evidence) (cs : List Claim) :
    review check_428e7be28098_28 e cs = .matchesText ↔ applies check_428e7be28098_28 e cs :=
  matches_iff check_428e7be28098_28 e cs
example : tests check_428e7be28098_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第三十四条（节选）　鼓励和支持居民委员会、村民委员会利用公共文化设施、名人旧居等场所，组织开展家教家风家训教育活动。
政策表述与事项
-/
def check_a6192947366f_34 : Rule := ⟨"", [.encourage, .support], .none, "居民委员会、村民委员会利用公共文化设施、名人旧居等场所，组织开展家教家风家训教育活动"⟩
theorem rule_a6192947366f_34 (e : Evidence) (cs : List Claim) :
    review check_a6192947366f_34 e cs = .matchesText ↔ applies check_a6192947366f_34 e cs :=
  matches_iff check_a6192947366f_34 e cs
example : tests check_a6192947366f_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第八条（节选）　鼓励具备专业知识、技能和取得相应资格的人员，提供专业志愿服务。
政策表述与事项
-/
def check_6a930fcade2b_8 : Rule := ⟨"", [.encourage], .none, "具备专业知识、技能和取得相应资格的人员，提供专业志愿服务"⟩
theorem rule_6a930fcade2b_8 (e : Evidence) (cs : List Claim) :
    review check_6a930fcade2b_8 e cs = .matchesText ↔ applies check_6a930fcade2b_8 e cs :=
  matches_iff check_6a930fcade2b_8 e cs
example : tests check_6a930fcade2b_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第六十六条（节选）　鼓励依法成立招标投标行业协会，加强行业自律。
政策表述与事项
-/
def check_e6718b0a6d5c_66 : Rule := ⟨"", [.encourage], .none, "依法成立招标投标行业协会，加强行业自律"⟩
theorem rule_e6718b0a6d5c_66 (e : Evidence) (cs : List Claim) :
    review check_e6718b0a6d5c_66 e cs = .matchesText ↔ applies check_e6718b0a6d5c_66 e cs :=
  matches_iff check_e6718b0a6d5c_66 e cs
example : tests check_e6718b0a6d5c_66 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第七条（节选）　鼓励和引导社会力量依法通过捐赠、设立基金、志愿服务等方式参与拥军优属工作。
政策表述与事项
-/
def check_e28281b09d7b_7 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量依法通过捐赠、设立基金、志愿服务等方式参与拥军优属工作"⟩
theorem rule_e28281b09d7b_7 (e : Evidence) (cs : List Claim) :
    review check_e28281b09d7b_7 e cs = .matchesText ↔ applies check_e28281b09d7b_7 e cs :=
  matches_iff check_e28281b09d7b_7 e cs
example : tests check_e28281b09d7b_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第六条（节选）　鼓励公民、法人或者其他组织对文物保护事业进行捐赠，或者投资建设文物保护设施。
政策表述与事项
-/
def check_a0463a945a8f_6 : Rule := ⟨"", [.encourage], .none, "公民、法人或者其他组织对文物保护事业进行捐赠，或者投资建设文物保护设施"⟩
theorem rule_a0463a945a8f_6 (e : Evidence) (cs : List Claim) :
    review check_a0463a945a8f_6 e cs = .matchesText ↔ applies check_a0463a945a8f_6 e cs :=
  matches_iff check_a0463a945a8f_6 e cs
example : tests check_a0463a945a8f_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第二十九条（节选）　鼓励有条件的市、县设立涉台专题博物馆、纪念馆或者在博物馆、纪念馆内设立涉台文物展区，提升博物馆、纪念馆两岸文化交流功能。
政策表述与资格
-/
def check_a0463a945a8f_29 : Rule := ⟨"", [.encourage], .qualification "有条件的", "市、县设立涉台专题博物馆、纪念馆或者在博物馆、纪念馆内设立涉台文物展区，提升博物馆、纪念馆两岸文化交流功能"⟩
theorem rule_a0463a945a8f_29 (e : Evidence) (cs : List Claim) :
    review check_a0463a945a8f_29 e cs = .matchesText ↔ applies check_a0463a945a8f_29 e cs :=
  matches_iff check_a0463a945a8f_29 e cs
example : tests check_a0463a945a8f_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第十四条（节选）　鼓励旅游经营者使用新能源、新材料，创建绿色环保企业，开发生态旅游产品。
政策表述与事项
-/
def check_50df47bf24e8_14 : Rule := ⟨"", [.encourage], .none, "旅游经营者使用新能源、新材料，创建绿色环保企业，开发生态旅游产品"⟩
theorem rule_50df47bf24e8_14 (e : Evidence) (cs : List Claim) :
    review check_50df47bf24e8_14 e cs = .matchesText ↔ applies check_50df47bf24e8_14 e cs :=
  matches_iff check_50df47bf24e8_14 e cs
example : tests check_50df47bf24e8_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第四十三条（节选）　鼓励旅游经营者建立完善旅游电子商务平台，开展旅游信息发布、商务预订、交易结算等服务。
政策表述与事项
-/
def check_50df47bf24e8_43 : Rule := ⟨"", [.encourage], .none, "旅游经营者建立完善旅游电子商务平台，开展旅游信息发布、商务预订、交易结算等服务"⟩
theorem rule_50df47bf24e8_43 (e : Evidence) (cs : List Claim) :
    review check_50df47bf24e8_43 e cs = .matchesText ↔ applies check_50df47bf24e8_43 e cs :=
  matches_iff check_50df47bf24e8_43 e cs
example : tests check_50df47bf24e8_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第四十五条（节选）　支持旅游市场对外开放，面向国际市场开展宣传和营销，建立与海上丝绸之路沿线国家和地区的旅游协作机制，提高旅游交流与合作水平。
政策表述与事项
-/
def check_50df47bf24e8_45 : Rule := ⟨"", [.support], .none, "旅游市场对外开放，面向国际市场开展宣传和营销，建立与海上丝绸之路沿线国家和地区的旅游协作机制，提高旅游交流与合作水平"⟩
theorem rule_50df47bf24e8_45 (e : Evidence) (cs : List Claim) :
    review check_50df47bf24e8_45 e cs = .matchesText ↔ applies check_50df47bf24e8_45 e cs :=
  matches_iff check_50df47bf24e8_45 e cs
example : tests check_50df47bf24e8_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第四十八条（节选）　鼓励旅游行业组织、旅游经营者联合台港澳有关方面共同开展宣传营销，推介一程多站旅游精品线路，开发旅游客源市场。
政策表述与事项
-/
def check_50df47bf24e8_48 : Rule := ⟨"", [.encourage], .none, "旅游行业组织、旅游经营者联合台港澳有关方面共同开展宣传营销，推介一程多站旅游精品线路，开发旅游客源市场"⟩
theorem rule_50df47bf24e8_48 (e : Evidence) (cs : List Claim) :
    review check_50df47bf24e8_48 e cs = .matchesText ↔ applies check_50df47bf24e8_48 e cs :=
  matches_iff check_50df47bf24e8_48 e cs
example : tests check_50df47bf24e8_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第四十九条（节选）　鼓励支持闽台港澳高等学校、职业院校、企业合作培养旅游人才，促进旅游人才的相互流通，推动旅游职业教育学历、从业资质资格互认。
政策表述与事项
-/
def check_50df47bf24e8_49 : Rule := ⟨"", [.encourage, .support], .none, "闽台港澳高等学校、职业院校、企业合作培养旅游人才，促进旅游人才的相互流通，推动旅游职业教育学历、从业资质资格互认"⟩
theorem rule_50df47bf24e8_49 (e : Evidence) (cs : List Claim) :
    review check_50df47bf24e8_49 e cs = .matchesText ↔ applies check_50df47bf24e8_49 e cs :=
  matches_iff check_50df47bf24e8_49 e cs
example : tests check_50df47bf24e8_49 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第二十九条（节选）　鼓励、支持和引导人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务。
政策表述与事项
-/
def check_db4030f7699c_29 : Rule := ⟨"", [.encourage, .support, .guide], .none, "人民团体、企业事业单位、社会组织以及其他组织和个人，开展有利于未成年人健康成长的社会活动和服务"⟩
theorem rule_db4030f7699c_29 (e : Evidence) (cs : List Claim) :
    review check_db4030f7699c_29 e cs = .matchesText ↔ applies check_db4030f7699c_29 e cs :=
  matches_iff check_db4030f7699c_29 e cs
example : tests check_db4030f7699c_29 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第三十一条（节选）　鼓励和支持有条件的幼儿园开设托班，招收三周岁以下幼儿，提供托育服务。
政策表述与资格
-/
def check_db4030f7699c_31 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "幼儿园开设托班，招收三周岁以下幼儿，提供托育服务"⟩
theorem rule_db4030f7699c_31 (e : Evidence) (cs : List Claim) :
    review check_db4030f7699c_31 e cs = .matchesText ↔ applies check_db4030f7699c_31 e cs :=
  matches_iff check_db4030f7699c_31 e cs
example : tests check_db4030f7699c_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第四条（节选）　鼓励、支持林业科学研究和科技创新，推广先进科学技术，促进科技兴林。
政策表述与事项
-/
def check_16e65e9f344c_4 : Rule := ⟨"", [.encourage, .support], .none, "林业科学研究和科技创新，推广先进科学技术，促进科技兴林"⟩
theorem rule_16e65e9f344c_4 (e : Evidence) (cs : List Claim) :
    review check_16e65e9f344c_4 e cs = .matchesText ↔ applies check_16e65e9f344c_4 e cs :=
  matches_iff check_16e65e9f344c_4 e cs
example : tests check_16e65e9f344c_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第八条（节选）　引导民营经济组织增强社会责任感与使命感，通过推进科技创新、加快绿色发展、促进稳定就业、投身乡村振兴、开展公益慈善、参与应急救灾等，积极回报社会，履行社会责任。
政策表述与事项
-/
def check_7598e0f34fdd_8 : Rule := ⟨"", [.guide], .none, "民营经济组织增强社会责任感与使命感，通过推进科技创新、加快绿色发展、促进稳定就业、投身乡村振兴、开展公益慈善、参与应急救灾等，积极回报社会，履行社会责任"⟩
theorem rule_7598e0f34fdd_8 (e : Evidence) (cs : List Claim) :
    review check_7598e0f34fdd_8 e cs = .matchesText ↔ applies check_7598e0f34fdd_8 e cs :=
  matches_iff check_7598e0f34fdd_8 e cs
example : tests check_7598e0f34fdd_8 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第十条（节选）　鼓励和支持本省民营经济组织与台湾地区加强合作，促进闽台经济融合发展。
政策表述与事项
-/
def check_7598e0f34fdd_10 : Rule := ⟨"", [.encourage, .support], .none, "本省民营经济组织与台湾地区加强合作，促进闽台经济融合发展"⟩
theorem rule_7598e0f34fdd_10 (e : Evidence) (cs : List Claim) :
    review check_7598e0f34fdd_10 e cs = .matchesText ↔ applies check_7598e0f34fdd_10 e cs :=
  matches_iff check_7598e0f34fdd_10 e cs
example : tests check_7598e0f34fdd_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第二十六条（节选）　支持有条件的地区建立银行与担保机构风险分担机制，对于银行和担保机构向民营经济组织的合作贷款，政府性融资担保机构、再担保机构和合作银行按照比例分担风险。
政策表述与资格
-/
def check_7598e0f34fdd_26 : Rule := ⟨"", [.support], .qualification "有条件的", "地区建立银行与担保机构风险分担机制，对于银行和担保机构向民营经济组织的合作贷款，政府性融资担保机构、再担保机构和合作银行按照比例分担风险"⟩
theorem rule_7598e0f34fdd_26 (e : Evidence) (cs : List Claim) :
    review check_7598e0f34fdd_26 e cs = .matchesText ↔ applies check_7598e0f34fdd_26 e cs :=
  matches_iff check_7598e0f34fdd_26 e cs
example : tests check_7598e0f34fdd_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第三十二条（节选）　鼓励、支持保险机构开发气象保险相关产品和服务，提升社会灾害救助能力。
政策表述与事项
-/
def check_2f2ccac6d2cf_32 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发气象保险相关产品和服务，提升社会灾害救助能力"⟩
theorem rule_2f2ccac6d2cf_32 (e : Evidence) (cs : List Claim) :
    review check_2f2ccac6d2cf_32 e cs = .matchesText ↔ applies check_2f2ccac6d2cf_32 e cs :=
  matches_iff check_2f2ccac6d2cf_32 e cs
example : tests check_2f2ccac6d2cf_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第七条（节选）　鼓励和支持社会资本投入水环境治理领域，推行水污染第三方治理。
政策表述与事项
-/
def check_b68f96ee18c7_7 : Rule := ⟨"", [.encourage, .support], .none, "社会资本投入水环境治理领域，推行水污染第三方治理"⟩
theorem rule_b68f96ee18c7_7 (e : Evidence) (cs : List Claim) :
    review check_b68f96ee18c7_7 e cs = .matchesText ↔ applies check_b68f96ee18c7_7 e cs :=
  matches_iff check_b68f96ee18c7_7 e cs
example : tests check_b68f96ee18c7_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第三十七条（节选）　鼓励采取森林与湿地建设、生态清淤、水塘拦截等生态处理方法，降低氮磷等污染物入河湖总量。
政策表述与事项
-/
def check_b68f96ee18c7_37 : Rule := ⟨"", [.encourage], .none, "采取森林与湿地建设、生态清淤、水塘拦截等生态处理方法，降低氮磷等污染物入河湖总量"⟩
theorem rule_b68f96ee18c7_37 (e : Evidence) (cs : List Claim) :
    review check_b68f96ee18c7_37 e cs = .matchesText ↔ applies check_b68f96ee18c7_37 e cs :=
  matches_iff check_b68f96ee18c7_37 e cs
example : tests check_b68f96ee18c7_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第五十四条（节选）　鼓励实行排污许可重点管理的企业事业单位和其他生产经营者主动减排，保障水功能区的水环境质量。
政策表述与事项
-/
def check_b68f96ee18c7_54 : Rule := ⟨"", [.encourage], .none, "实行排污许可重点管理的企业事业单位和其他生产经营者主动减排，保障水功能区的水环境质量"⟩
theorem rule_b68f96ee18c7_54 (e : Evidence) (cs : List Claim) :
    review check_b68f96ee18c7_54 e cs = .matchesText ↔ applies check_b68f96ee18c7_54 e cs :=
  matches_iff check_b68f96ee18c7_54 e cs
example : tests check_b68f96ee18c7_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第十七条（节选）　鼓励法学专家、法律工作者、法律专业学生等加入法治宣传教育讲师团和普法志愿者队伍，参与有关单位和部门开展的法律咨询、法治讲座、法律援助等活动。
政策表述与事项
-/
def check_a256317e1ab8_17 : Rule := ⟨"", [.encourage], .none, "法学专家、法律工作者、法律专业学生等加入法治宣传教育讲师团和普法志愿者队伍，参与有关单位和部门开展的法律咨询、法治讲座、法律援助等活动"⟩
theorem rule_a256317e1ab8_17 (e : Evidence) (cs : List Claim) :
    review check_a256317e1ab8_17 e cs = .matchesText ↔ applies check_a256317e1ab8_17 e cs :=
  matches_iff check_a256317e1ab8_17 e cs
example : tests check_a256317e1ab8_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第四十五条（节选）　鼓励在闽台湾农渔民参与乡村振兴，在用地、融资、开拓内销市场等方面提供更多便利；
政策表述与事项
-/
def check_94ce44fbded7_45 : Rule := ⟨"", [.encourage], .none, "在闽台湾农渔民参与乡村振兴，在用地、融资、开拓内销市场等方面提供更多便利"⟩
theorem rule_94ce44fbded7_45 (e : Evidence) (cs : List Claim) :
    review check_94ce44fbded7_45 e cs = .matchesText ↔ applies check_94ce44fbded7_45 e cs :=
  matches_iff check_94ce44fbded7_45 e cs
example : tests check_94ce44fbded7_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第三十六条（节选）　鼓励、引导渔业船舶参加保险或者建立安全自救互救等多种形式的非商业性互助保障制度。
政策表述与事项
-/
def check_e15f6fdb746a_36 : Rule := ⟨"", [.encourage, .guide], .none, "渔业船舶参加保险或者建立安全自救互救等多种形式的非商业性互助保障制度"⟩
theorem rule_e15f6fdb746a_36 (e : Evidence) (cs : List Claim) :
    review check_e15f6fdb746a_36 e cs = .matchesText ↔ applies check_e15f6fdb746a_36 e cs :=
  matches_iff check_e15f6fdb746a_36 e cs
example : tests check_e15f6fdb746a_36 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第三条（节选）　鼓励、引导国内外经济组织和个人依法投资建设、经营港口，依法保护投资者的合法权益。
政策表述与事项
-/
def check_5ab1fd097ab2_3 : Rule := ⟨"", [.encourage, .guide], .none, "国内外经济组织和个人依法投资建设、经营港口，依法保护投资者的合法权益"⟩
theorem rule_5ab1fd097ab2_3 (e : Evidence) (cs : List Claim) :
    review check_5ab1fd097ab2_3 e cs = .matchesText ↔ applies check_5ab1fd097ab2_3 e cs :=
  matches_iff check_5ab1fd097ab2_3 e cs
example : tests check_5ab1fd097ab2_3 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第七条（节选）　鼓励、引导牲畜养殖、屠宰、加工、配送、销售一体化发展，培育和创立地方特色品牌。
政策表述与事项
-/
def check_f61940fa982d_7 : Rule := ⟨"", [.encourage, .guide], .none, "牲畜养殖、屠宰、加工、配送、销售一体化发展，培育和创立地方特色品牌"⟩
theorem rule_f61940fa982d_7 (e : Evidence) (cs : List Claim) :
    review check_f61940fa982d_7 e cs = .matchesText ↔ applies check_f61940fa982d_7 e cs :=
  matches_iff check_f61940fa982d_7 e cs
example : tests check_f61940fa982d_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第三十六条（节选）　鼓励工业企业开展节能环保技术改造，加大科研投入力度，开发节能环保型产品。
政策表述与事项
-/
def check_a6d04900bfbf_36 : Rule := ⟨"", [.encourage], .none, "工业企业开展节能环保技术改造，加大科研投入力度，开发节能环保型产品"⟩
theorem rule_a6d04900bfbf_36 (e : Evidence) (cs : List Claim) :
    review check_a6d04900bfbf_36 e cs = .matchesText ↔ applies check_a6d04900bfbf_36 e cs :=
  matches_iff check_a6d04900bfbf_36 e cs
example : tests check_a6d04900bfbf_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第五十四条（节选）　鼓励金融机构发展绿色信贷、绿色保险、绿色债券等绿色金融业务，探索建立政府财政贴息、助保金等绿色扶持机制。
政策表述与事项
-/
def check_a6d04900bfbf_54 : Rule := ⟨"", [.encourage], .none, "金融机构发展绿色信贷、绿色保险、绿色债券等绿色金融业务，探索建立政府财政贴息、助保金等绿色扶持机制"⟩
theorem rule_a6d04900bfbf_54 (e : Evidence) (cs : List Claim) :
    review check_a6d04900bfbf_54 e cs = .matchesText ↔ applies check_a6d04900bfbf_54 e cs :=
  matches_iff check_a6d04900bfbf_54 e cs
example : tests check_a6d04900bfbf_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第六十七条（节选）　支持公安机关、人民检察院、人民法院在办理破坏资源环境的刑事、民事案件中探索建立生态恢复性司法机制，综合运用刑事处罚与民事赔偿等责任承担方式，依法责令破坏资源环境行为人履行生态恢复责任，实现办案的法律效果、社会效果和生态效果的有机统一。
政策表述与事项
-/
def check_a6d04900bfbf_67 : Rule := ⟨"", [.support], .none, "公安机关、人民检察院、人民法院在办理破坏资源环境的刑事、民事案件中探索建立生态恢复性司法机制，综合运用刑事处罚与民事赔偿等责任承担方式，依法责令破坏资源环境行为人履行生态恢复责任，实现办案的法律效果、社会效果和生态效果的有机统一"⟩
theorem rule_a6d04900bfbf_67 (e : Evidence) (cs : List Claim) :
    review check_a6d04900bfbf_67 e cs = .matchesText ↔ applies check_a6d04900bfbf_67 e cs :=
  matches_iff check_a6d04900bfbf_67 e cs
example : tests check_a6d04900bfbf_67 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第六十一条（节选）　鼓励将大气监测、污水处理、固体废物处置等环境保护设施作为生态环境宣传教育的重要场所，定期向公众开放。
政策表述与事项
-/
def check_476cf185ee3b_61 : Rule := ⟨"", [.encourage], .none, "将大气监测、污水处理、固体废物处置等环境保护设施作为生态环境宣传教育的重要场所，定期向公众开放"⟩
theorem rule_476cf185ee3b_61 (e : Evidence) (cs : List Claim) :
    review check_476cf185ee3b_61 e cs = .matchesText ↔ applies check_476cf185ee3b_61 e cs :=
  matches_iff check_476cf185ee3b_61 e cs
example : tests check_476cf185ee3b_61 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第六条（节选）　鼓励保险公司探索参与电梯日常使用与维护保养管理，强化风险的事前防范。
政策表述与事项
-/
def check_28cf3d04b0e9_6 : Rule := ⟨"", [.encourage], .none, "保险公司探索参与电梯日常使用与维护保养管理，强化风险的事前防范"⟩
theorem rule_28cf3d04b0e9_6 (e : Evidence) (cs : List Claim) :
    review check_28cf3d04b0e9_6 e cs = .matchesText ↔ applies check_28cf3d04b0e9_6 e cs :=
  matches_iff check_28cf3d04b0e9_6 e cs
example : tests check_28cf3d04b0e9_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第七条（节选）　鼓励电梯生产、使用管理、维护保养等单位采用先进技术和科学管理手段，提高电梯安全性能和管理水平，增强事故防范和应急救援能力。
政策表述与事项
-/
def check_28cf3d04b0e9_7 : Rule := ⟨"", [.encourage], .none, "电梯生产、使用管理、维护保养等单位采用先进技术和科学管理手段，提高电梯安全性能和管理水平，增强事故防范和应急救援能力"⟩
theorem rule_28cf3d04b0e9_7 (e : Evidence) (cs : List Claim) :
    review check_28cf3d04b0e9_7 e cs = .matchesText ↔ applies check_28cf3d04b0e9_7 e cs :=
  matches_iff check_28cf3d04b0e9_7 e cs
example : tests check_28cf3d04b0e9_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第十三条（节选）　鼓励电梯使用管理单位和维护保养单位建立电梯远程监测系统，对电梯运行情况实施远程监测，提高故障预警、事故防范和应急救援能力。
政策表述与事项
-/
def check_28cf3d04b0e9_13 : Rule := ⟨"", [.encourage], .none, "电梯使用管理单位和维护保养单位建立电梯远程监测系统，对电梯运行情况实施远程监测，提高故障预警、事故防范和应急救援能力"⟩
theorem rule_28cf3d04b0e9_13 (e : Evidence) (cs : List Claim) :
    review check_28cf3d04b0e9_13 e cs = .matchesText ↔ applies check_28cf3d04b0e9_13 e cs :=
  matches_iff check_28cf3d04b0e9_13 e cs
example : tests check_28cf3d04b0e9_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第九条（节选）　鼓励和支持企业、高等院校、科研机构与知识产权服务机构等建立产业知识产权创新联合体，建立知识产权转化工作机制，加强关键领域知识产权创造与运营。
政策表述与事项
-/
def check_1a181ee11d8c_9 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校、科研机构与知识产权服务机构等建立产业知识产权创新联合体，建立知识产权转化工作机制，加强关键领域知识产权创造与运营"⟩
theorem rule_1a181ee11d8c_9 (e : Evidence) (cs : List Claim) :
    review check_1a181ee11d8c_9 e cs = .matchesText ↔ applies check_1a181ee11d8c_9 e cs :=
  matches_iff check_1a181ee11d8c_9 e cs
example : tests check_1a181ee11d8c_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第四十六条（节选）　支持建设知识产权服务业集聚区，引进国际知识产权高端服务机构，吸引跨国公司在本省设立研发中心和专利技术转化中心。
政策表述与事项
-/
def check_1a181ee11d8c_46 : Rule := ⟨"", [.support], .none, "建设知识产权服务业集聚区，引进国际知识产权高端服务机构，吸引跨国公司在本省设立研发中心和专利技术转化中心"⟩
theorem rule_1a181ee11d8c_46 (e : Evidence) (cs : List Claim) :
    review check_1a181ee11d8c_46 e cs = .matchesText ↔ applies check_1a181ee11d8c_46 e cs :=
  matches_iff check_1a181ee11d8c_46 e cs
example : tests check_1a181ee11d8c_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第三十五条（节选）　鼓励金融机构利用信用信息优化信贷产品、信用评估和风险管理，为经营主体提供优质金融服务。
政策表述与事项
-/
def check_57dff31da651_35 : Rule := ⟨"", [.encourage], .none, "金融机构利用信用信息优化信贷产品、信用评估和风险管理，为经营主体提供优质金融服务"⟩
theorem rule_57dff31da651_35 (e : Evidence) (cs : List Claim) :
    review check_57dff31da651_35 e cs = .matchesText ↔ applies check_57dff31da651_35 e cs :=
  matches_iff check_57dff31da651_35 e cs
example : tests check_57dff31da651_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第三十八条（节选）　鼓励信用服务机构开展跨区域、跨行业、跨领域信用协作，加强信用信息共享和应用，推动信用评价、信用报告等信用产品异地互认，跨行业、领域互认，跨境互认。
政策表述与事项
-/
def check_57dff31da651_38 : Rule := ⟨"", [.encourage], .none, "信用服务机构开展跨区域、跨行业、跨领域信用协作，加强信用信息共享和应用，推动信用评价、信用报告等信用产品异地互认，跨行业、领域互认，跨境互认"⟩
theorem rule_57dff31da651_38 (e : Evidence) (cs : List Claim) :
    review check_57dff31da651_38 e cs = .matchesText ↔ applies check_57dff31da651_38 e cs :=
  matches_iff check_57dff31da651_38 e cs
example : tests check_57dff31da651_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第四十条（节选）　鼓励成立信用服务行业组织，加强行业自律管理，发挥信用服务行业组织对成员的行为导引、规则约束、权益保护等作用。
政策表述与事项
-/
def check_57dff31da651_40 : Rule := ⟨"", [.encourage], .none, "成立信用服务行业组织，加强行业自律管理，发挥信用服务行业组织对成员的行为导引、规则约束、权益保护等作用"⟩
theorem rule_57dff31da651_40 (e : Evidence) (cs : List Claim) :
    review check_57dff31da651_40 e cs = .matchesText ↔ applies check_57dff31da651_40 e cs :=
  matches_iff check_57dff31da651_40 e cs
example : tests check_57dff31da651_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第十七条（节选）　鼓励和支持公民、法人和其他组织结合各自情况，申报并建设社会科学普及基地。
政策表述与事项
-/
def check_aa9f8bfcad5f_17 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织结合各自情况，申报并建设社会科学普及基地"⟩
theorem rule_aa9f8bfcad5f_17 (e : Evidence) (cs : List Claim) :
    review check_aa9f8bfcad5f_17 e cs = .matchesText ↔ applies check_aa9f8bfcad5f_17 e cs :=
  matches_iff check_aa9f8bfcad5f_17 e cs
example : tests check_aa9f8bfcad5f_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第十二条（节选）　鼓励在干部教育培训中增加科普内容，提高公职人员科学履职能力。
政策表述与事项
-/
def check_d253e906b541_12 : Rule := ⟨"", [.encourage], .none, "在干部教育培训中增加科普内容，提高公职人员科学履职能力"⟩
theorem rule_d253e906b541_12 (e : Evidence) (cs : List Claim) :
    review check_d253e906b541_12 e cs = .matchesText ↔ applies check_d253e906b541_12 e cs :=
  matches_iff check_d253e906b541_12 e cs
example : tests check_d253e906b541_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第九条（节选）　鼓励公民、法人或者其他组织自主开展科学技术创新活动，研究开发具有自主知识产权的科学技术成果并实施有效转化。
政策表述与事项
-/
def check_4463078aba46_9 : Rule := ⟨"", [.encourage], .none, "公民、法人或者其他组织自主开展科学技术创新活动，研究开发具有自主知识产权的科学技术成果并实施有效转化"⟩
theorem rule_4463078aba46_9 (e : Evidence) (cs : List Claim) :
    review check_4463078aba46_9 e cs = .matchesText ↔ applies check_4463078aba46_9 e cs :=
  matches_iff check_4463078aba46_9 e cs
example : tests check_4463078aba46_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第四十三条（节选）　鼓励开展闽台知识产权领域的交流与合作，建立闽台知识产权保护工作协调机制，依法保护知识产权。
政策表述与事项
-/
def check_4463078aba46_43 : Rule := ⟨"", [.encourage], .none, "开展闽台知识产权领域的交流与合作，建立闽台知识产权保护工作协调机制，依法保护知识产权"⟩
theorem rule_4463078aba46_43 (e : Evidence) (cs : List Claim) :
    review check_4463078aba46_43 e cs = .matchesText ↔ applies check_4463078aba46_43 e cs :=
  matches_iff check_4463078aba46_43 e cs
example : tests check_4463078aba46_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第二十四条（节选）　鼓励创新储备粮轮换机制，探索改进储备粮管理模式，实现储备粮常储常新。
政策表述与事项
-/
def check_3eec6a90b5bc_24 : Rule := ⟨"", [.encourage], .none, "创新储备粮轮换机制，探索改进储备粮管理模式，实现储备粮常储常新"⟩
theorem rule_3eec6a90b5bc_24 (e : Evidence) (cs : List Claim) :
    review check_3eec6a90b5bc_24 e cs = .matchesText ↔ applies check_3eec6a90b5bc_24 e cs :=
  matches_iff check_3eec6a90b5bc_24 e cs
example : tests check_3eec6a90b5bc_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第十二条（节选）　鼓励县级以上地方红十字会与台湾地区红十字组织开展人道救援救助和水上救生、居家养老照护、临终关怀等志愿服务合作交流，组织开展培训，兴办与红十字会宗旨相符的人道公益项目。
政策表述与事项
-/
def check_73a95ddf73e6_12 : Rule := ⟨"", [.encourage], .none, "县级以上地方红十字会与台湾地区红十字组织开展人道救援救助和水上救生、居家养老照护、临终关怀等志愿服务合作交流，组织开展培训，兴办与红十字会宗旨相符的人道公益项目"⟩
theorem rule_73a95ddf73e6_12 (e : Evidence) (cs : List Claim) :
    review check_73a95ddf73e6_12 e cs = .matchesText ↔ applies check_73a95ddf73e6_12 e cs :=
  matches_iff check_73a95ddf73e6_12 e cs
example : tests check_73a95ddf73e6_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第七条（节选）　鼓励和支持绿色建筑技术的研究、开发、示范、推广和宣传培训，促进绿色建筑技术创新和知识普及。
政策表述与事项
-/
def check_86fe564a3c5e_7 : Rule := ⟨"", [.encourage, .support], .none, "绿色建筑技术的研究、开发、示范、推广和宣传培训，促进绿色建筑技术创新和知识普及"⟩
theorem rule_86fe564a3c5e_7 (e : Evidence) (cs : List Claim) :
    review check_86fe564a3c5e_7 e cs = .matchesText ↔ applies check_86fe564a3c5e_7 e cs :=
  matches_iff check_86fe564a3c5e_7 e cs
example : tests check_86fe564a3c5e_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第三十六条（节选）　鼓励和支持企业研发、生产、经营老年人需求的家居、康复辅助等产品，开发养老服务项目。
政策表述与事项
-/
def check_852b3b54a213_36 : Rule := ⟨"", [.encourage, .support], .none, "企业研发、生产、经营老年人需求的家居、康复辅助等产品，开发养老服务项目"⟩
theorem rule_852b3b54a213_36 (e : Evidence) (cs : List Claim) :
    review check_852b3b54a213_36 e cs = .matchesText ↔ applies check_852b3b54a213_36 e cs :=
  matches_iff check_852b3b54a213_36 e cs
example : tests check_852b3b54a213_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第四十四条（节选）　鼓励机关、企业事业单位以及其他组织开放有关场所、设施，为邻近社区的老年人提供服务。
政策表述与事项
-/
def check_852b3b54a213_44 : Rule := ⟨"", [.encourage], .none, "机关、企业事业单位以及其他组织开放有关场所、设施，为邻近社区的老年人提供服务"⟩
theorem rule_852b3b54a213_44 (e : Evidence) (cs : List Claim) :
    review check_852b3b54a213_44 e cs = .matchesText ↔ applies check_852b3b54a213_44 e cs :=
  matches_iff check_852b3b54a213_44 e cs
example : tests check_852b3b54a213_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第四十五条（节选）　支持社会力量设立社区综合服务信息平台，连接各类专业化服务组织，推行全省统一的养老服务专用号，开展无线呼叫服务、远程监控、紧急救援等，为老年人提供助餐、助行、助医等服务。
政策表述与事项
-/
def check_852b3b54a213_45 : Rule := ⟨"", [.support], .none, "社会力量设立社区综合服务信息平台，连接各类专业化服务组织，推行全省统一的养老服务专用号，开展无线呼叫服务、远程监控、紧急救援等，为老年人提供助餐、助行、助医等服务"⟩
theorem rule_852b3b54a213_45 (e : Evidence) (cs : List Claim) :
    review check_852b3b54a213_45 e cs = .matchesText ↔ applies check_852b3b54a213_45 e cs :=
  matches_iff check_852b3b54a213_45 e cs
example : tests check_852b3b54a213_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第三十九条（节选）　县级以上地方人民政府鼓励和引导民间资本加大对节能行业的投入，多方面拓宽融资渠道，积极培育、指导节能领域先进企业上市融资和发行债券。
政策表述与事项
-/
def check_d3d7983851b4_39 : Rule := ⟨"县级以上地方人民政府", [.encourage, .guide], .none, "民间资本加大对节能行业的投入，多方面拓宽融资渠道，积极培育、指导节能领域先进企业上市融资和发行债券"⟩
theorem rule_d3d7983851b4_39 (e : Evidence) (cs : List Claim) :
    review check_d3d7983851b4_39 e cs = .matchesText ↔ applies check_d3d7983851b4_39 e cs :=
  matches_iff check_d3d7983851b4_39 e cs
example : tests check_d3d7983851b4_39 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第三十条（节选）　鼓励企业或者个人建立出租汽车服务站，为出租汽车客运经营者、驾驶员提供休憩、餐饮、保洁等服务。
政策表述与事项
-/
def check_5a4237eca946_30 : Rule := ⟨"", [.encourage], .none, "企业或者个人建立出租汽车服务站，为出租汽车客运经营者、驾驶员提供休憩、餐饮、保洁等服务"⟩
theorem rule_5a4237eca946_30 (e : Evidence) (cs : List Claim) :
    review check_5a4237eca946_30 e cs = .matchesText ↔ applies check_5a4237eca946_30 e cs :=
  matches_iff check_5a4237eca946_30 e cs
example : tests check_5a4237eca946_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第三十一条（节选）　鼓励道路货物运输企业采用甩挂运输方式，建设、改造满足甩挂运输要求、装备先进的道路运输站（场），按照标准化的生产业务流程和设施设备开展甩挂运输。
政策表述与事项
-/
def check_5a4237eca946_31 : Rule := ⟨"", [.encourage], .none, "道路货物运输企业采用甩挂运输方式，建设、改造满足甩挂运输要求、装备先进的道路运输站（场），按照标准化的生产业务流程和设施设备开展甩挂运输"⟩
theorem rule_5a4237eca946_31 (e : Evidence) (cs : List Claim) :
    review check_5a4237eca946_31 e cs = .matchesText ↔ applies check_5a4237eca946_31 e cs :=
  matches_iff check_5a4237eca946_31 e cs
example : tests check_5a4237eca946_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第四十七条（节选）　鼓励、引导闽江、九龙江流域内种植业、养殖业、林业等产业的生产经营者发展循环经济，实施资源综合利用。
政策表述与事项
-/
def check_c69bb6a47609_47 : Rule := ⟨"", [.encourage, .guide], .none, "闽江、九龙江流域内种植业、养殖业、林业等产业的生产经营者发展循环经济，实施资源综合利用"⟩
theorem rule_c69bb6a47609_47 (e : Evidence) (cs : List Claim) :
    review check_c69bb6a47609_47 e cs = .matchesText ↔ applies check_c69bb6a47609_47 e cs :=
  matches_iff check_c69bb6a47609_47 e cs
example : tests check_c69bb6a47609_47 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第十五条（节选）　支持开展闽台之间地震科技交流与合作，推进双方地震监测台网的联网联测，加强台湾海峡海域地震监测、预测工作。
政策表述与事项
-/
def check_184ed64d7549_15 : Rule := ⟨"", [.support], .none, "开展闽台之间地震科技交流与合作，推进双方地震监测台网的联网联测，加强台湾海峡海域地震监测、预测工作"⟩
theorem rule_184ed64d7549_15 (e : Evidence) (cs : List Claim) :
    review check_184ed64d7549_15 e cs = .matchesText ↔ applies check_184ed64d7549_15 e cs :=
  matches_iff check_184ed64d7549_15 e cs
example : tests check_184ed64d7549_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第十八条（节选）　鼓励专门学校与职业教育学校建立交流合作机制，畅通专门学校学生升学、就业渠道。
政策表述与事项
-/
def check_9e5c80193a1b_18 : Rule := ⟨"", [.encourage], .none, "专门学校与职业教育学校建立交流合作机制，畅通专门学校学生升学、就业渠道"⟩
theorem rule_9e5c80193a1b_18 (e : Evidence) (cs : List Claim) :
    review check_9e5c80193a1b_18 e cs = .matchesText ↔ applies check_9e5c80193a1b_18 e cs :=
  matches_iff check_9e5c80193a1b_18 e cs
example : tests check_9e5c80193a1b_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
