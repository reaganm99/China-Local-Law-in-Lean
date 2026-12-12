import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第九条（节选）　乡镇人民代表大会每次会议举行预备会议，由上次会议主席团主持。
明示承办与办理环节
-/
def check_b2708d2804de_9 : Rule :=
  ⟨"乡镇人民代表大会每次会议举行预备会议，", false, .presidium, "上次会议主席团", .operation, "主持"⟩
theorem rule_b2708d2804de_9 (e : Evidence) :
    review check_b2708d2804de_9 e = .matched ↔ confirmed check_b2708d2804de_9 e :=
  matched_iff check_b2708d2804de_9 e
example : tests check_b2708d2804de_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第三十四条（节选）　代表资格审查委员会的组成人员在任期内需要调整的，由主席团提请大会通过。
明示承办与办理环节
-/
def check_b2708d2804de_34 : Rule :=
  ⟨"代表资格审查委员会的组成人员在任期内需要调整的，", false, .presidium, "主席团", .submission, "提请大会通过"⟩
theorem rule_b2708d2804de_34 (e : Evidence) :
    review check_b2708d2804de_34 e = .matched ↔ confirmed check_b2708d2804de_34 e :=
  matched_iff check_b2708d2804de_34 e
example : tests check_b2708d2804de_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第三十六条（节选）　补选产生的乡镇人民代表大会代表依照本条规定进行代表资格审查后，由主席团公布代表名单。
明示承办与办理环节
-/
def check_b2708d2804de_36 : Rule :=
  ⟨"补选产生的乡镇人民代表大会代表依照本条规定进行代表资格审查后，", false, .presidium, "主席团", .publication, "公布代表名单"⟩
theorem rule_b2708d2804de_36 (e : Evidence) :
    review check_b2708d2804de_36 e = .matched ↔ confirmed check_b2708d2804de_36 e :=
  matched_iff check_b2708d2804de_36 e
example : tests check_b2708d2804de_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第三十七条（节选）　代表资格审查委员会对代表辞职被接受、代表职务被罢免、代表迁出或者调离本行政区域等终止代表资格的情形以及暂停、恢复执行代表职务的情况，向乡镇人民代表大会主席团提出报告，并由乡镇人民代表大会予以公告。
明示承办与办理环节
-/
def check_b2708d2804de_37 : Rule :=
  ⟨"代表资格审查委员会对代表辞职被接受、代表职务被罢免、代表迁出或者调离本行政区域等终止代表资格的情形以及暂停、恢复执行代表职务的情况，向乡镇人民代表大会主席团提出报告，并", false, .assembly, "乡镇人民代表大会", .publication, "予以公告"⟩
theorem rule_b2708d2804de_37 (e : Evidence) :
    review check_b2708d2804de_37 e = .matched ↔ confirmed check_b2708d2804de_37 e :=
  matched_iff check_b2708d2804de_37 e
example : tests check_b2708d2804de_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第十条（节选）　省人民代表大会会议期间，专门委员会组成人员提出辞职的，由主席团提请大会全体会议决定；
明示承办与办理环节
-/
def check_e2fabd448f96_10 : Rule :=
  ⟨"省人民代表大会会议期间，专门委员会组成人员提出辞职的，", false, .presidium, "主席团", .submission, "提请大会全体会议决定"⟩
theorem rule_e2fabd448f96_10 (e : Evidence) :
    review check_e2fabd448f96_10 e = .matched ↔ confirmed check_e2fabd448f96_10 e :=
  matched_iff check_e2fabd448f96_10 e
example : tests check_e2fabd448f96_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省人民代表大会专门委员会工作条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949
原文节选
第二十二条（节选）　对与本委员会有关的法律、行政法规、地方性法规、上级和本级人民代表大会及其常务委员会决议、决定的贯彻实施情况进行检查监督，必要时向省人民代表大会常务委员会主任会议提出报告，并由主任会议决定提请常务委员会列入会议议程。
明示承办与办理环节
-/
def check_e2fabd448f96_22 : Rule :=
  ⟨"对与本委员会有关的法律、行政法规、地方性法规、上级和本级人民代表大会及其常务委员会决议、决定的贯彻实施情况进行检查监督，必要时向省人民代表大会常务委员会主任会议提出报告，并", false, .meeting, "主任会议", .decision, "决定提请常务委员会列入会议议程"⟩
theorem rule_e2fabd448f96_22 (e : Evidence) :
    review check_e2fabd448f96_22 e = .matched ↔ confirmed check_e2fabd448f96_22 e :=
  matched_iff check_e2fabd448f96_22 e
example : tests check_e2fabd448f96_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第十一条（节选）　常务委员会会议议程草案、日程草案，由主任会议提请常务委员会全体会议决定。
明示承办与办理环节
-/
def check_4ed353778875_11 : Rule :=
  ⟨"常务委员会会议议程草案、日程草案，", false, .meeting, "主任会议", .submission, "提请常务委员会全体会议决定"⟩
theorem rule_4ed353778875_11 (e : Evidence) :
    review check_4ed353778875_11 e = .matched ↔ confirmed check_4ed353778875_11 e :=
  matched_iff check_4ed353778875_11 e
example : tests check_4ed353778875_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第五十七条（节选）　常务委员会制定和修改的地方性法规及其解释，通过的决议、决定、人事任免事项，关于省人民代表大会代表选举、补选、辞职、罢免等事项，由常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_4ed353778875_57 : Rule :=
  ⟨"常务委员会制定和修改的地方性法规及其解释，通过的决议、决定、人事任免事项，关于省人民代表大会代表选举、补选、辞职、罢免等事项，", false, .standing, "常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_4ed353778875_57 (e : Evidence) :
    review check_4ed353778875_57 e = .matched ↔ confirmed check_4ed353778875_57 e :=
  matched_iff check_4ed353778875_57 e
example : tests check_4ed353778875_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第六条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_294b2a91c307_6 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_294b2a91c307_6 (e : Evidence) :
    review check_294b2a91c307_6 e = .matched ↔ confirmed check_294b2a91c307_6 e :=
  matched_iff check_294b2a91c307_6 e
example : tests check_294b2a91c307_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第三十八条（节选）　秘书处根据各代表团的审议意见进行修改，提出表决稿，由主席团提请大会全体会议表决。
明示承办与办理环节
-/
def check_294b2a91c307_38 : Rule :=
  ⟨"秘书处根据各代表团的审议意见进行修改，提出表决稿，", false, .presidium, "主席团", .submission, "提请大会全体会议表决"⟩
theorem rule_294b2a91c307_38 (e : Evidence) :
    review check_294b2a91c307_38 e = .matched ↔ confirmed check_294b2a91c307_38 e :=
  matched_iff check_294b2a91c307_38 e
example : tests check_294b2a91c307_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第四十六条（节选）　各专门委员会成员名单草案经代表酝酿后，由大会全体会议表决。
明示承办与办理环节
-/
def check_294b2a91c307_46 : Rule :=
  ⟨"各专门委员会成员名单草案经代表酝酿后，", false, .meeting, "大会全体会议", .approval, "表决"⟩
theorem rule_294b2a91c307_46 (e : Evidence) :
    review check_294b2a91c307_46 e = .matched ↔ confirmed check_294b2a91c307_46 e :=
  matched_iff check_294b2a91c307_46 e
example : tests check_294b2a91c307_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第五十二条（节选）　省人民代表大会常务委员会组成人员、专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_294b2a91c307_52 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员、专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_294b2a91c307_52 (e : Evidence) :
    review check_294b2a91c307_52 e = .matched ↔ confirmed check_294b2a91c307_52 e :=
  matched_iff check_294b2a91c307_52 e
example : tests check_294b2a91c307_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第三十条（节选）　行政机关分立、合并、撤销或者职权转移的，由继续行使其职权的行政机关受理信访事项；
明示承办与办理环节
-/
def check_b6b5b679d27a_30 : Rule :=
  ⟨"行政机关分立、合并、撤销或者职权转移的，", false, .body, "继续行使其职权的行政机关", .operation, "受理信访事项"⟩
theorem rule_b6b5b679d27a_30 (e : Evidence) :
    review check_b6b5b679d27a_30 e = .matched ↔ confirmed check_b6b5b679d27a_30 e :=
  matched_iff check_b6b5b679d27a_30 e
example : tests check_b6b5b679d27a_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第十三条（节选）　各级体育主管部门提出用于全民健身活动的体育设施（以下简称全民健身设施）设置规划布局建议，由规划部门在组织编制城市规划时统筹安排。
明示承办与办理环节
-/
def check_1e18a7c7c51a_13 : Rule :=
  ⟨"各级体育主管部门提出用于全民健身活动的体育设施（以下简称全民健身设施）设置规划布局建议，", false, .organization, "规划部门在组织", .drafting, "编制城市规划时统筹安排"⟩
theorem rule_1e18a7c7c51a_13 (e : Evidence) :
    review check_1e18a7c7c51a_13 e = .matched ↔ confirmed check_1e18a7c7c51a_13 e :=
  matched_iff check_1e18a7c7c51a_13 e
example : tests check_1e18a7c7c51a_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第九条（节选）　经批准的公路规划需要修改的，经科学论证后，由原编制机关提出修改方案，
明示承办与办理环节
-/
def check_e1ae4f51926f_9 : Rule :=
  ⟨"经批准的公路规划需要修改的，经科学论证后，", false, .body, "原编制机关", .drafting, "提出修改方案"⟩
theorem rule_e1ae4f51926f_9 (e : Evidence) :
    review check_e1ae4f51926f_9 e = .matched ↔ confirmed check_e1ae4f51926f_9 e :=
  matched_iff check_e1ae4f51926f_9 e
example : tests check_e1ae4f51926f_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第二十四条（节选）　内河水域发生重大污染事故的，由地方人民政府负责统一组织、协调清污工作。
明示承办与办理环节
-/
def check_7881c7da7e2e_24 : Rule :=
  ⟨"内河水域发生重大污染事故的，", false, .government, "地方人民政府", .operation, "负责统一组织、协调清污工作"⟩
theorem rule_7881c7da7e2e_24 (e : Evidence) :
    review check_7881c7da7e2e_24 e = .matched ↔ confirmed check_7881c7da7e2e_24 e :=
  matched_iff check_7881c7da7e2e_24 e
example : tests check_7881c7da7e2e_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第六条（节选）　乡道、村道的建设和养护以及村道的管理，由乡镇人民政府负责。
明示承办与办理环节
-/
def check_d1053381eeca_6 : Rule :=
  ⟨"乡道、村道的建设和养护以及村道的管理，", false, .government, "乡镇人民政府", .operation, "负责"⟩
theorem rule_d1053381eeca_6 (e : Evidence) :
    review check_d1053381eeca_6 e = .matched ↔ confirmed check_d1053381eeca_6 e :=
  matched_iff check_d1053381eeca_6 e
example : tests check_d1053381eeca_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第四十七条（节选）　证书样式由省农村集体资产主管部门统一制定。
明示承办与办理环节
-/
def check_59d375b99fa9_47 : Rule :=
  ⟨"证书样式", false, .department, "省农村集体资产主管部门", .drafting, "统一制定"⟩
theorem rule_59d375b99fa9_47 (e : Evidence) :
    review check_59d375b99fa9_47 e = .matched ↔ confirmed check_59d375b99fa9_47 e :=
  matched_iff check_59d375b99fa9_47 e
example : tests check_59d375b99fa9_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第十三条（节选）　立法规划、立法计划的调整，由主任会议决定。
明示承办与办理环节
-/
def check_b6c8d2f959a6_13 : Rule :=
  ⟨"立法规划、立法计划的调整，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_b6c8d2f959a6_13 (e : Evidence) :
    review check_b6c8d2f959a6_13 e = .matched ↔ confirmed check_b6c8d2f959a6_13 e :=
  matched_iff check_b6c8d2f959a6_13 e
example : tests check_b6c8d2f959a6_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第四十条（节选）　省人民代表大会全体会议决定授权常务委员会审议的地方性法规案，由主任会议决定列入会议议程。
明示承办与办理环节
-/
def check_b6c8d2f959a6_40 : Rule :=
  ⟨"省人民代表大会全体会议决定授权常务委员会审议的地方性法规案，", false, .meeting, "主任会议", .decision, "决定列入会议议程"⟩
theorem rule_b6c8d2f959a6_40 (e : Evidence) :
    review check_b6c8d2f959a6_40 e = .matched ↔ confirmed check_b6c8d2f959a6_40 e :=
  matched_iff check_b6c8d2f959a6_40 e
example : tests check_b6c8d2f959a6_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第四十八条（节选）　鉴定机构指使鉴定人作虚假鉴定的，由省司法行政部门撤销登记。
明示承办与办理环节
-/
def check_8fa0cd95c18d_48 : Rule :=
  ⟨"鉴定机构指使鉴定人作虚假鉴定的，", false, .department, "省司法行政部门", .response, "撤销登记"⟩
theorem rule_8fa0cd95c18d_48 (e : Evidence) :
    review check_8fa0cd95c18d_48 e = .matched ↔ confirmed check_8fa0cd95c18d_48 e :=
  matched_iff check_8fa0cd95c18d_48 e
example : tests check_8fa0cd95c18d_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第二十五条（节选）　县级人民政府管辖的各类开发区内的人员，参加乡级人民代表大会代表选举的具体办法，由县级人民代表大会常务委员会决定。
明示承办与办理环节
-/
def check_85a0262c198f_25 : Rule :=
  ⟨"县级人民政府管辖的各类开发区内的人员，参加乡级人民代表大会代表选举的具体办法，", false, .standing, "县级人民代表大会常务委员会", .decision, "决定"⟩
theorem rule_85a0262c198f_25 (e : Evidence) :
    review check_85a0262c198f_25 e = .matched ↔ confirmed check_85a0262c198f_25 e :=
  matched_iff check_85a0262c198f_25 e
example : tests check_85a0262c198f_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第六十二条（节选）　补选上一级人民代表大会代表，在人民代表大会会议上进行时，由人民代表大会主席团主持；
明示承办与办理环节
-/
def check_85a0262c198f_62 : Rule :=
  ⟨"补选上一级人民代表大会代表，在人民代表大会会议上进行时，", false, .presidium, "人民代表大会主席团", .operation, "主持"⟩
theorem rule_85a0262c198f_62 (e : Evidence) :
    review check_85a0262c198f_62 e = .matched ↔ confirmed check_85a0262c198f_62 e :=
  matched_iff check_85a0262c198f_62 e
example : tests check_85a0262c198f_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第十七条（节选）　已经或者可能造成环境污染，暂时无法确定责任人或者责任人不具备处理能力的，由所在地县级以上地方人民政府组织先行处理，
明示承办与办理环节
-/
def check_b3896a6eb331_17 : Rule :=
  ⟨"已经或者可能造成环境污染，暂时无法确定责任人或者责任人不具备处理能力的，", false, .government, "所在地县级以上地方人民政府", .operation, "组织先行处理"⟩
theorem rule_b3896a6eb331_17 (e : Evidence) :
    review check_b3896a6eb331_17 e = .matched ↔ confirmed check_b3896a6eb331_17 e :=
  matched_iff check_b3896a6eb331_17 e
example : tests check_b3896a6eb331_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第三十四条（节选）　在市辖区行政区域内，由设区的市人民政府批准。
明示承办与办理环节
-/
def check_9ab3ca9b6267_34 : Rule :=
  ⟨"在市辖区行政区域内，", false, .government, "设区的市人民政府", .approval, "批准"⟩
theorem rule_9ab3ca9b6267_34 (e : Evidence) :
    review check_9ab3ca9b6267_34 e = .matched ↔ confirmed check_9ab3ca9b6267_34 e :=
  matched_iff check_9ab3ca9b6267_34 e
example : tests check_9ab3ca9b6267_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第六条（节选）　地方志由地方志工作机构组织编纂，
明示承办与办理环节
-/
def check_d1b8ff1eb0d5_6 : Rule :=
  ⟨"地方志", false, .agency, "地方志工作机构", .operation, "组织编纂"⟩
theorem rule_d1b8ff1eb0d5_6 (e : Evidence) :
    review check_d1b8ff1eb0d5_6 e = .matched ↔ confirmed check_d1b8ff1eb0d5_6 e :=
  matched_iff check_d1b8ff1eb0d5_6 e
example : tests check_d1b8ff1eb0d5_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第十六条（节选）　具体审查验收办法由省地方志工作机构制定，
明示承办与办理环节
-/
def check_d1b8ff1eb0d5_16 : Rule :=
  ⟨"具体审查验收办法", false, .agency, "省地方志工作机构", .drafting, "制定"⟩
theorem rule_d1b8ff1eb0d5_16 (e : Evidence) :
    review check_d1b8ff1eb0d5_16 e = .matched ↔ confirmed check_d1b8ff1eb0d5_16 e :=
  matched_iff check_d1b8ff1eb0d5_16 e
example : tests check_d1b8ff1eb0d5_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第十二条（节选）　城市公共绿地、防护绿地、生产绿地和风景林地的绿化，由城市人民政府建设（园林）行政主管部门负责组织建设；
明示承办与办理环节
-/
def check_bb839f39828d_12 : Rule :=
  ⟨"城市公共绿地、防护绿地、生产绿地和风景林地的绿化，", false, .department, "城市人民政府建设（园林）行政主管部门", .operation, "负责组织建设"⟩
theorem rule_bb839f39828d_12 (e : Evidence) :
    review check_bb839f39828d_12 e = .matched ↔ confirmed check_bb839f39828d_12 e :=
  matched_iff check_bb839f39828d_12 e
example : tests check_bb839f39828d_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第十五条（节选）　资格审查由省人民政府建设（园林）行政主管部门负责。
明示承办与办理环节
-/
def check_bb839f39828d_15 : Rule :=
  ⟨"资格审查", false, .department, "省人民政府建设（园林）行政主管部门", .operation, "负责"⟩
theorem rule_bb839f39828d_15 (e : Evidence) :
    review check_bb839f39828d_15 e = .matched ↔ confirmed check_bb839f39828d_15 e :=
  matched_iff check_bb839f39828d_15 e
example : tests check_bb839f39828d_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第十七条（节选）　城市的公共绿地、防护绿地、风景林地、行道树及干道绿化带的绿化，由城市人民政府建设（园林）行政主管部门负责管理；
明示承办与办理环节
-/
def check_bb839f39828d_17 : Rule :=
  ⟨"城市的公共绿地、防护绿地、风景林地、行道树及干道绿化带的绿化，", false, .department, "城市人民政府建设（园林）行政主管部门", .operation, "负责管理"⟩
theorem rule_bb839f39828d_17 (e : Evidence) :
    review check_bb839f39828d_17 e = .matched ↔ confirmed check_bb839f39828d_17 e :=
  matched_iff check_bb839f39828d_17 e
example : tests check_bb839f39828d_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第十条（节选）　划定的基本农田保护区，由县级土地管理部门登记造册，
明示承办与办理环节
-/
def check_34af40edb745_10 : Rule :=
  ⟨"划定的基本农田保护区，", false, .department, "县级土地管理部门", .operation, "登记造册"⟩
theorem rule_34af40edb745_10 (e : Evidence) :
    review check_34af40edb745_10 e = .matched ↔ confirmed check_34af40edb745_10 e :=
  matched_iff check_34af40edb745_10 e
example : tests check_34af40edb745_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第五十三条（节选）　饮用水水源一级、二级保护区内已有的排污口，由县级以上地方人民政府责令限期拆除；
明示承办与办理环节
-/
def check_f5c26ac4078e_53 : Rule :=
  ⟨"饮用水水源一级、二级保护区内已有的排污口，", false, .government, "县级以上地方人民政府", .order, "责令限期拆除"⟩
theorem rule_f5c26ac4078e_53 (e : Evidence) :
    review check_f5c26ac4078e_53 e = .matched ↔ confirmed check_f5c26ac4078e_53 e :=
  matched_iff check_f5c26ac4078e_53 e
example : tests check_f5c26ac4078e_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第十九条（节选）　对见义勇为人员，由县级以上地方人民政府颁发奖金，
明示承办与办理环节
-/
def check_2e4bcff4c1f2_19 : Rule :=
  ⟨"对见义勇为人员，", false, .government, "县级以上地方人民政府", .operation, "颁发奖金"⟩
theorem rule_2e4bcff4c1f2_19 (e : Evidence) :
    review check_2e4bcff4c1f2_19 e = .matched ↔ confirmed check_2e4bcff4c1f2_19 e :=
  matched_iff check_2e4bcff4c1f2_19 e
example : tests check_2e4bcff4c1f2_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第三十九条（节选）　依法应当开展的安全评价、认证、检测、检验事项，由具备国家规定资质条件的安全生产技术服务机构承担。
明示承办与办理环节
-/
def check_003a0d56f5bc_39 : Rule :=
  ⟨"依法应当开展的安全评价、认证、检测、检验事项，", false, .agency, "具备国家规定资质条件的安全生产技术服务机构", .operation, "承担"⟩
theorem rule_003a0d56f5bc_39 (e : Evidence) :
    review check_003a0d56f5bc_39 e = .matched ↔ confirmed check_003a0d56f5bc_39 e :=
  matched_iff check_003a0d56f5bc_39 e
example : tests check_003a0d56f5bc_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第三十八条（节选）　具体办法由省人民政府规定。
明示承办与办理环节
-/
def check_d8eb20f487d2_38 : Rule :=
  ⟨"具体办法", false, .government, "省人民政府", .decision, "规定"⟩
theorem rule_d8eb20f487d2_38 (e : Evidence) :
    review check_d8eb20f487d2_38 e = .matched ↔ confirmed check_d8eb20f487d2_38 e :=
  matched_iff check_d8eb20f487d2_38 e
example : tests check_d8eb20f487d2_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第五十条（节选）　情节严重的，由县级教育行政部门撤销其教师资格，
明示承办与办理环节
-/
def check_d8eb20f487d2_50 : Rule :=
  ⟨"情节严重的，", false, .department, "县级教育行政部门", .response, "撤销其教师资格"⟩
theorem rule_d8eb20f487d2_50 (e : Evidence) :
    review check_d8eb20f487d2_50 e = .matched ↔ confirmed check_d8eb20f487d2_50 e :=
  matched_iff check_d8eb20f487d2_50 e
example : tests check_d8eb20f487d2_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第三十二条（节选）　年度代表工作计划由常务委员会主任会议通过，
明示承办与办理环节
-/
def check_082aca1a2496_32 : Rule :=
  ⟨"年度代表工作计划", false, .meeting, "常务委员会主任会议", .approval, "通过"⟩
theorem rule_082aca1a2496_32 (e : Evidence) :
    review check_082aca1a2496_32 e = .matched ↔ confirmed check_082aca1a2496_32 e :=
  matched_iff check_082aca1a2496_32 e
example : tests check_082aca1a2496_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第八条（节选）　技工学校的教师资格由劳动行政部门审核，
明示承办与办理环节
-/
def check_59e9445b233c_8 : Rule :=
  ⟨"技工学校的教师资格", false, .department, "劳动行政部门", .approval, "审核"⟩
theorem rule_59e9445b233c_8 (e : Evidence) :
    review check_59e9445b233c_8 e = .matched ↔ confirmed check_59e9445b233c_8 e :=
  matched_iff check_59e9445b233c_8 e
example : tests check_59e9445b233c_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第十五条（节选）　属于集体所有的，由集体经济组织组织造林绿化；
明示承办与办理环节
-/
def check_00d744c7fbe9_15 : Rule :=
  ⟨"属于集体所有的，", false, .organization, "集体经济组织", .operation, "组织造林绿化"⟩
theorem rule_00d744c7fbe9_15 (e : Evidence) :
    review check_00d744c7fbe9_15 e = .matched ↔ confirmed check_00d744c7fbe9_15 e :=
  matched_iff check_00d744c7fbe9_15 e
example : tests check_00d744c7fbe9_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第二十七条（节选）　本办法具体应用中的问题，由省人民政府负责解释。
明示承办与办理环节
-/
def check_222e627e9f62_27 : Rule :=
  ⟨"本办法具体应用中的问题，", false, .government, "省人民政府", .response, "负责解释"⟩
theorem rule_222e627e9f62_27 (e : Evidence) :
    review check_222e627e9f62_27 e = .matched ↔ confirmed check_222e627e9f62_27 e :=
  matched_iff check_222e627e9f62_27 e
example : tests check_222e627e9f62_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第二十七条（节选）　幼儿园、中小学、中等职业学校开展家庭教育指导课程的内容、课时等具体事项，由设区的市教育部门提出指导意见。
明示承办与办理环节
-/
def check_fe8beeab724c_27 : Rule :=
  ⟨"幼儿园、中小学、中等职业学校开展家庭教育指导课程的内容、课时等具体事项，", false, .department, "设区的市教育部门", .drafting, "提出指导意见"⟩
theorem rule_fe8beeab724c_27 (e : Evidence) :
    review check_fe8beeab724c_27 e = .matched ↔ confirmed check_fe8beeab724c_27 e :=
  matched_iff check_fe8beeab724c_27 e
example : tests check_fe8beeab724c_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第五十三条（节选）　违反本条例第八条规定，广告使用的语言文字、数字、标点符号和计量单位等不符合国家有关规范、标准和规定的，由市场监督管理部门责令广告发布者限期改正，
明示承办与办理环节
-/
def check_48cf6f57df5d_53 : Rule :=
  ⟨"违反本条例第八条规定，广告使用的语言文字、数字、标点符号和计量单位等不符合国家有关规范、标准和规定的，", false, .department, "市场监督管理部门", .order, "责令广告发布者限期改正"⟩
theorem rule_48cf6f57df5d_53 (e : Evidence) :
    review check_48cf6f57df5d_53 e = .matched ↔ confirmed check_48cf6f57df5d_53 e :=
  matched_iff check_48cf6f57df5d_53 e
example : tests check_48cf6f57df5d_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第四十九条（节选）　违反本条例第十七条和第二十二条第三款的规定，一个项目经理部及其项目经理同时承担两个以上大中型工程主体部分的施工业务，或者从事工程建设中介服务业务的执业人员同时在两个以上中介服务机构执业的，由建设行政主管部门责令改正，
明示承办与办理环节
-/
def check_1c8035c2d78a_49 : Rule :=
  ⟨"违反本条例第十七条和第二十二条第三款的规定，一个项目经理部及其项目经理同时承担两个以上大中型工程主体部分的施工业务，或者从事工程建设中介服务业务的执业人员同时在两个以上中介服务机构执业的，", false, .department, "建设行政主管部门", .order, "责令改正"⟩
theorem rule_1c8035c2d78a_49 (e : Evidence) :
    review check_1c8035c2d78a_49 e = .matched ↔ confirmed check_1c8035c2d78a_49 e :=
  matched_iff check_1c8035c2d78a_49 e
example : tests check_1c8035c2d78a_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第十二条（节选）　组织役前教育的时间、内容、方式以及相关保障等，由省人民政府征兵办公室规定。
明示承办与办理环节
-/
def check_53d5586fa099_12 : Rule :=
  ⟨"组织役前教育的时间、内容、方式以及相关保障等，", false, .office, "省人民政府征兵办公室", .decision, "规定"⟩
theorem rule_53d5586fa099_12 (e : Evidence) :
    review check_53d5586fa099_12 e = .matched ↔ confirmed check_53d5586fa099_12 e :=
  matched_iff check_53d5586fa099_12 e
example : tests check_53d5586fa099_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第十六条（节选）　文物的保养维护工程、抢险加固工程、修缮工程、保护性设施建设工程、迁移工程等文物保护工程应当由具有相应资质的单位承担。
明示承办与办理环节
-/
def check_42e7901bd425_16 : Rule :=
  ⟨"文物的保养维护工程、抢险加固工程、修缮工程、保护性设施建设工程、迁移工程等文物保护工程应当", false, .unit, "具有相应资质的单位", .operation, "承担"⟩
theorem rule_42e7901bd425_16 (e : Evidence) :
    review check_42e7901bd425_16 e = .matched ↔ confirmed check_42e7901bd425_16 e :=
  matched_iff check_42e7901bd425_16 e
example : tests check_42e7901bd425_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第二十七条（节选）　一、二级文物应当由省文物行政部门组织专家评审确定，
明示承办与办理环节
-/
def check_42e7901bd425_27 : Rule :=
  ⟨"一、二级文物应当", false, .department, "省文物行政部门", .operation, "组织专家评审确定"⟩
theorem rule_42e7901bd425_27 (e : Evidence) :
    review check_42e7901bd425_27 e = .matched ↔ confirmed check_42e7901bd425_27 e :=
  matched_iff check_42e7901bd425_27 e
example : tests check_42e7901bd425_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第三十条（节选）　国有文物收藏单位法定代表人离任时必须办理藏品移交手续，并由主管的文物行政部门作出书面检查结论。
明示承办与办理环节
-/
def check_42e7901bd425_30 : Rule :=
  ⟨"国有文物收藏单位法定代表人离任时必须办理藏品移交手续，并", false, .department, "主管的文物行政部门", .decision, "作出书面检查结论"⟩
theorem rule_42e7901bd425_30 (e : Evidence) :
    review check_42e7901bd425_30 e = .matched ↔ confirmed check_42e7901bd425_30 e :=
  matched_iff check_42e7901bd425_30 e
example : tests check_42e7901bd425_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第十八条（节选）　核电厂所在地设区的市、县（市、区）人民政府指定的部门依据法律、法规、规章以及上级相关应急预案，结合当地实际，制定本地区核事故应急预案，并按照规定报上级机关审查批准后，由本级人民政府发布实施。
明示承办与办理环节
-/
def check_933d4736365f_18 : Rule :=
  ⟨"核电厂所在地设区的市、县（市、区）人民政府指定的部门依据法律、法规、规章以及上级相关应急预案，结合当地实际，制定本地区核事故应急预案，并按照规定报上级机关审查批准后，", false, .government, "本级人民政府", .publication, "发布实施"⟩
theorem rule_933d4736365f_18 (e : Evidence) :
    review check_933d4736365f_18 e = .matched ↔ confirmed check_933d4736365f_18 e :=
  matched_iff check_933d4736365f_18 e
example : tests check_933d4736365f_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第三十一条（节选）　根据核事故应急需要，实行跨省地区封锁以及导致干线交通中断或者口岸关闭的地区封锁的，由省人民政府报请国务院决定。
明示承办与办理环节
-/
def check_933d4736365f_31 : Rule :=
  ⟨"根据核事故应急需要，实行跨省地区封锁以及导致干线交通中断或者口岸关闭的地区封锁的，", false, .government, "省人民政府", .submission, "报请国务院决定"⟩
theorem rule_933d4736365f_31 (e : Evidence) :
    review check_933d4736365f_31 e = .matched ↔ confirmed check_933d4736365f_31 e :=
  matched_iff check_933d4736365f_31 e
example : tests check_933d4736365f_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第六条（节选）　电力、供水以及其他单位兴建的水库（以下简称自建水库），由建设单位负责组建管理单位。
明示承办与办理环节
-/
def check_d62f180aa3a4_6 : Rule :=
  ⟨"电力、供水以及其他单位兴建的水库（以下简称自建水库），", false, .unit, "建设单位", .operation, "负责组建管理单位"⟩
theorem rule_d62f180aa3a4_6 (e : Evidence) :
    review check_d62f180aa3a4_6 e = .matched ↔ confirmed check_d62f180aa3a4_6 e :=
  matched_iff check_d62f180aa3a4_6 e
example : tests check_d62f180aa3a4_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第四十三条（节选）　违反本条例第三十三条第一款、第三十五条规定的，由县级以上地方人民政府责令限期拆除、关闭，
明示承办与办理环节
-/
def check_d62f180aa3a4_43 : Rule :=
  ⟨"违反本条例第三十三条第一款、第三十五条规定的，", false, .government, "县级以上地方人民政府", .order, "责令限期拆除、关闭"⟩
theorem rule_d62f180aa3a4_43 (e : Evidence) :
    review check_d62f180aa3a4_43 e = .matched ↔ confirmed check_d62f180aa3a4_43 e :=
  matched_iff check_d62f180aa3a4_43 e
example : tests check_d62f180aa3a4_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第四十五条（节选）　对不符合水库注册登记条件的塘坝，其所有者、管理者应当加强安全运行管理，具体管理办法由省人民政府制定。
明示承办与办理环节
-/
def check_d62f180aa3a4_45 : Rule :=
  ⟨"对不符合水库注册登记条件的塘坝，其所有者、管理者应当加强安全运行管理，具体管理办法", false, .government, "省人民政府", .drafting, "制定"⟩
theorem rule_d62f180aa3a4_45 (e : Evidence) :
    review check_d62f180aa3a4_45 e = .matched ↔ confirmed check_d62f180aa3a4_45 e :=
  matched_iff check_d62f180aa3a4_45 e
example : tests check_d62f180aa3a4_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第四十九条（节选）　本条例规定的行政处罚，由水行政主管部门实施。
明示承办与办理环节
-/
def check_2ec49ccdef84_49 : Rule :=
  ⟨"本条例规定的行政处罚，", false, .department, "水行政主管部门", .operation, "实施"⟩
theorem rule_2ec49ccdef84_49 (e : Evidence) :
    review check_2ec49ccdef84_49 e = .matched ↔ confirmed check_2ec49ccdef84_49 e :=
  matched_iff check_2ec49ccdef84_49 e
example : tests check_2ec49ccdef84_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第十五条（节选）　同一项目用海包含多个海域使用类型的，由对相应海域使用类型有审批权的最高一级地方人民政府审批。
明示承办与办理环节
-/
def check_4a1e892b9c1c_15 : Rule :=
  ⟨"同一项目用海包含多个海域使用类型的，", false, .government, "对相应海域使用类型有审批权的最高一级地方人民政府", .approval, "审批"⟩
theorem rule_4a1e892b9c1c_15 (e : Evidence) :
    review check_4a1e892b9c1c_15 e = .matched ↔ confirmed check_4a1e892b9c1c_15 e :=
  matched_iff check_4a1e892b9c1c_15 e
example : tests check_4a1e892b9c1c_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第十六条（节选）　国家下达的内海、领海、专属经济区和其他管辖海域的捕捞限额总量，由省人民政府渔业渔政主管部门提出分解方案，
明示承办与办理环节
-/
def check_9467bd115ba2_16 : Rule :=
  ⟨"国家下达的内海、领海、专属经济区和其他管辖海域的捕捞限额总量，", false, .department, "省人民政府渔业渔政主管部门", .drafting, "提出分解方案"⟩
theorem rule_9467bd115ba2_16 (e : Evidence) :
    review check_9467bd115ba2_16 e = .matched ↔ confirmed check_9467bd115ba2_16 e :=
  matched_iff check_9467bd115ba2_16 e
example : tests check_9467bd115ba2_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第四十条（节选）　因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，由县级以上地方人民政府组织实施修复。
明示承办与办理环节
-/
def check_76bd6ac33b75_40 : Rule :=
  ⟨"因重大自然灾害造成湿地破坏，以及湿地修复责任主体灭失或者无法确定的，", false, .government, "县级以上地方人民政府", .operation, "组织实施修复"⟩
theorem rule_76bd6ac33b75_40 (e : Evidence) :
    review check_76bd6ac33b75_40 e = .matched ↔ confirmed check_76bd6ac33b75_40 e :=
  matched_iff check_76bd6ac33b75_40 e
example : tests check_76bd6ac33b75_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第五十二条（节选）　违法行为人因被宣告破产等原因丧失修复能力的，由县级以上地方人民政府组织实施修复。
明示承办与办理环节
-/
def check_76bd6ac33b75_52 : Rule :=
  ⟨"违法行为人因被宣告破产等原因丧失修复能力的，", false, .government, "县级以上地方人民政府", .operation, "组织实施修复"⟩
theorem rule_76bd6ac33b75_52 (e : Evidence) :
    review check_76bd6ac33b75_52 e = .matched ↔ confirmed check_76bd6ac33b75_52 e :=
  matched_iff check_76bd6ac33b75_52 e
example : tests check_76bd6ac33b75_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第二十九条（节选）　电梯层门钥匙、电梯轿厢内操纵箱钥匙和电梯启动钥匙应当由电梯使用单位统一管理。
明示承办与办理环节
-/
def check_0f7841316b79_29 : Rule :=
  ⟨"电梯层门钥匙、电梯轿厢内操纵箱钥匙和电梯启动钥匙应当", false, .unit, "电梯使用单位", .operation, "统一管理"⟩
theorem rule_0f7841316b79_29 (e : Evidence) :
    review check_0f7841316b79_29 e = .matched ↔ confirmed check_0f7841316b79_29 e :=
  matched_iff check_0f7841316b79_29 e
example : tests check_0f7841316b79_29 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第十六条（节选）　交费单位未按时足额缴纳、代扣代缴社会保险费或者在缓缴期满后不足额补缴社会保险费的，由税务机关责令限期缴纳或者补足，
明示承办与办理环节
-/
def check_5503d16dbad6_16 : Rule :=
  ⟨"交费单位未按时足额缴纳、代扣代缴社会保险费或者在缓缴期满后不足额补缴社会保险费的，", false, .body, "税务机关", .order, "责令限期缴纳或者补足"⟩
theorem rule_5503d16dbad6_16 (e : Evidence) :
    review check_5503d16dbad6_16 e = .matched ↔ confirmed check_5503d16dbad6_16 e :=
  matched_iff check_5503d16dbad6_16 e
example : tests check_5503d16dbad6_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第三十四条（节选）　本条例由江苏省人民代表大会常务委员会负责解释。
明示承办与办理环节
-/
def check_04dab6aed38c_34 : Rule :=
  ⟨"本条例", false, .standing, "江苏省人民代表大会常务委员会", .response, "负责解释"⟩
theorem rule_04dab6aed38c_34 (e : Evidence) :
    review check_04dab6aed38c_34 e = .matched ↔ confirmed check_04dab6aed38c_34 e :=
  matched_iff check_04dab6aed38c_34 e
example : tests check_04dab6aed38c_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第四十九条（节选）　超标粮食处置费用按照粮食权属关系，由县级以上地方人民政府分别承担。
明示承办与办理环节
-/
def check_41ab8e815aa6_49 : Rule :=
  ⟨"超标粮食处置费用按照粮食权属关系，", false, .government, "县级以上地方人民政府", .operation, "分别承担"⟩
theorem rule_41ab8e815aa6_49 (e : Evidence) :
    review check_41ab8e815aa6_49 e = .matched ↔ confirmed check_41ab8e815aa6_49 e :=
  matched_iff check_41ab8e815aa6_49 e
example : tests check_41ab8e815aa6_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第三十二条（节选）　行政机关工作人员不自行回避，当事人又未申请回避的，由该工作人员所属行政机关责令其回避。
明示承办与办理环节
-/
def check_9058c6e11002_32 : Rule :=
  ⟨"行政机关工作人员不自行回避，当事人又未申请回避的，", false, .body, "该工作人员所属行政机关", .order, "责令其回避"⟩
theorem rule_9058c6e11002_32 (e : Evidence) :
    review check_9058c6e11002_32 e = .matched ↔ confirmed check_9058c6e11002_32 e :=
  matched_iff check_9058c6e11002_32 e
example : tests check_9058c6e11002_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第三十五条（节选）　铁路沿线县级以上地方人民政府在职责范围内负责的铁路安全隐患排查、处置等工作，由地方铁路管理部门具体组织落实。
明示承办与办理环节
-/
def check_3dd2126df802_35 : Rule :=
  ⟨"铁路沿线县级以上地方人民政府在职责范围内负责的铁路安全隐患排查、处置等工作，", false, .department, "地方铁路管理部门", .operation, "具体组织落实"⟩
theorem rule_3dd2126df802_35 (e : Evidence) :
    review check_3dd2126df802_35 e = .matched ↔ confirmed check_3dd2126df802_35 e :=
  matched_iff check_3dd2126df802_35 e
example : tests check_3dd2126df802_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第五十六条（节选）　违反本条例规定，公民、法人和其他组织在申报非物质文化遗产代表性项目及其保护单位或者代表性传承人的过程中弄虚作假的，由文化主管部门责令改正，
明示承办与办理环节
-/
def check_3790a84de09f_56 : Rule :=
  ⟨"违反本条例规定，公民、法人和其他组织在申报非物质文化遗产代表性项目及其保护单位或者代表性传承人的过程中弄虚作假的，", false, .department, "文化主管部门", .order, "责令改正"⟩
theorem rule_3790a84de09f_56 (e : Evidence) :
    review check_3790a84de09f_56 e = .matched ↔ confirmed check_3790a84de09f_56 e :=
  matched_iff check_3790a84de09f_56 e
example : tests check_3790a84de09f_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第三十六条（节选）　代理银行违反本条例规定，不按照规定收纳、清算非税收入，或者不及时将非税收入划转国库或者非税收入财政专户的，由财政部门责令改正；
明示承办与办理环节
-/
def check_77baf3d05e85_36 : Rule :=
  ⟨"代理银行违反本条例规定，不按照规定收纳、清算非税收入，或者不及时将非税收入划转国库或者非税收入财政专户的，", false, .department, "财政部门", .order, "责令改正"⟩
theorem rule_77baf3d05e85_36 (e : Evidence) :
    review check_77baf3d05e85_36 e = .matched ↔ confirmed check_77baf3d05e85_36 e :=
  matched_iff check_77baf3d05e85_36 e
example : tests check_77baf3d05e85_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
