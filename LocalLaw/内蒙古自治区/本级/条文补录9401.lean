import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第四十五条（节选）　出版公开发行的宗教出版物，按照国家出版管理的规定办理。
按明文援引核对办理
-/
def check_2e018201071f_45 : Rule :=
  ⟨"出版公开发行的宗教出版物，", "按照", "国家出版管理的规定", "办理", .direct⟩
theorem rule_2e018201071f_45 (e : Evidence) :
    review check_2e018201071f_45 e = success check_2e018201071f_45.mode ↔
    e.scope check_2e018201071f_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2e018201071f_45.authority = .yes ∧ e.version check_2e018201071f_45.authority = .yes ∧
    route check_2e018201071f_45 e = .yes ∧ e.performed check_2e018201071f_45.act = .yes ∧
    e.conformity check_2e018201071f_45.authority check_2e018201071f_45.act = .yes :=
  success_iff check_2e018201071f_45 e
example : tests check_2e018201071f_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第二十七条（节选）　少数民族语言文字的使用，由自治区人民政府依照宪法、法律的有关规定，制定具体办法。
按明文援引核对办理
-/
def check_8b478eeaee30_27 : Rule :=
  ⟨"少数民族语言文字的使用，由自治区人民政府", "依照", "宪法、法律的有关规定", "制定具体办法", .direct⟩
theorem rule_8b478eeaee30_27 (e : Evidence) :
    review check_8b478eeaee30_27 e = success check_8b478eeaee30_27.mode ↔
    e.scope check_8b478eeaee30_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8b478eeaee30_27.authority = .yes ∧ e.version check_8b478eeaee30_27.authority = .yes ∧
    route check_8b478eeaee30_27 e = .yes ∧ e.performed check_8b478eeaee30_27.act = .yes ∧
    e.conformity check_8b478eeaee30_27.authority check_8b478eeaee30_27.act = .yes :=
  success_iff check_8b478eeaee30_27 e
example : tests check_8b478eeaee30_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第六十一条（节选）　已取得集体建设用地使用权，无权属争议，用地规模符合相关用地标准，且国土空间规划属于工业、商业等经营性用途的，土地使用权人可以按照集体经营性建设用地入市相关规定办理用地手续，缴纳集体经营性建设用地价款和相关税费。
按明文援引核对办理
-/
def check_6e04ed47fe64_61 : Rule :=
  ⟨"已取得集体建设用地使用权，无权属争议，用地规模符合相关用地标准，且国土空间规划属于工业、商业等经营性用途的，土地使用权人可以", "按照", "集体经营性建设用地入市相关规定", "办理用地手续，缴纳集体经营性建设用地价款和相关税费", .direct⟩
theorem rule_6e04ed47fe64_61 (e : Evidence) :
    review check_6e04ed47fe64_61 e = success check_6e04ed47fe64_61.mode ↔
    e.scope check_6e04ed47fe64_61.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6e04ed47fe64_61.authority = .yes ∧ e.version check_6e04ed47fe64_61.authority = .yes ∧
    route check_6e04ed47fe64_61 e = .yes ∧ e.performed check_6e04ed47fe64_61.act = .yes ∧
    e.conformity check_6e04ed47fe64_61.authority check_6e04ed47fe64_61.act = .yes :=
  success_iff check_6e04ed47fe64_61 e
example : tests check_6e04ed47fe64_61 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c99de34b5d
原文节选
第九条（节选）　具体实施办法由自治区人民政府根据国务院有关规定制定。
按明文援引核对办理
-/
def check_ffca3d5b83f3_9 : Rule :=
  ⟨"具体实施办法由自治区人民政府", "根据", "国务院有关规定", "制定", .direct⟩
theorem rule_ffca3d5b83f3_9 (e : Evidence) :
    review check_ffca3d5b83f3_9 e = success check_ffca3d5b83f3_9.mode ↔
    e.scope check_ffca3d5b83f3_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ffca3d5b83f3_9.authority = .yes ∧ e.version check_ffca3d5b83f3_9.authority = .yes ∧
    route check_ffca3d5b83f3_9 e = .yes ∧ e.performed check_ffca3d5b83f3_9.act = .yes ∧
    e.conformity check_ffca3d5b83f3_9.authority check_ffca3d5b83f3_9.act = .yes :=
  success_iff check_ffca3d5b83f3_9 e
example : tests check_ffca3d5b83f3_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c883d90
原文节选
第十二条（节选）　直接从江河、湖泊或者地下取用水资源的单位和个人，应当申请领取取水许可证，并按照国家和自治区有关规定缴纳水资源税。
按明文援引核对办理
-/
def check_f3810f119ebd_12 : Rule :=
  ⟨"直接从江河、湖泊或者地下取用水资源的单位和个人，应当申请领取取水许可证，并", "按照", "国家和自治区有关规定", "缴纳水资源税", .direct⟩
theorem rule_f3810f119ebd_12 (e : Evidence) :
    review check_f3810f119ebd_12 e = success check_f3810f119ebd_12.mode ↔
    e.scope check_f3810f119ebd_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f3810f119ebd_12.authority = .yes ∧ e.version check_f3810f119ebd_12.authority = .yes ∧
    route check_f3810f119ebd_12 e = .yes ∧ e.performed check_f3810f119ebd_12.act = .yes ∧
    e.conformity check_f3810f119ebd_12.authority check_f3810f119ebd_12.act = .yes :=
  success_iff check_f3810f119ebd_12 e
example : tests check_f3810f119ebd_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第三十二条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_b0bcb7d13d80_32 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_b0bcb7d13d80_32 (e : Evidence) :
    review check_b0bcb7d13d80_32 e = success check_b0bcb7d13d80_32.mode ↔
    e.scope check_b0bcb7d13d80_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b0bcb7d13d80_32.authority = .yes ∧ e.version check_b0bcb7d13d80_32.authority = .yes ∧
    route check_b0bcb7d13d80_32 e = .yes ∧ e.performed check_b0bcb7d13d80_32.act = .yes ∧
    e.conformity check_b0bcb7d13d80_32.authority check_b0bcb7d13d80_32.act = .yes :=
  success_iff check_b0bcb7d13d80_32 e
example : tests check_b0bcb7d13d80_32 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第十五条（节选）　林木种子生产经营许可证的核发依照《中华人民共和国种子法》和国家有关规定执行。
按明文援引核对办理
-/
def check_740fc5c5dd7d_15 : Rule :=
  ⟨"林木种子生产经营许可证的核发", "依照", "《中华人民共和国种子法》和国家有关规定", "执行", .direct⟩
theorem rule_740fc5c5dd7d_15 (e : Evidence) :
    review check_740fc5c5dd7d_15 e = success check_740fc5c5dd7d_15.mode ↔
    e.scope check_740fc5c5dd7d_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_740fc5c5dd7d_15.authority = .yes ∧ e.version check_740fc5c5dd7d_15.authority = .yes ∧
    route check_740fc5c5dd7d_15 e = .yes ∧ e.performed check_740fc5c5dd7d_15.act = .yes ∧
    e.conformity check_740fc5c5dd7d_15.authority check_740fc5c5dd7d_15.act = .yes :=
  success_iff check_740fc5c5dd7d_15 e
example : tests check_740fc5c5dd7d_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第十六条（节选）　政府采购的采购人、相关代理机构以及依法应当进行招标投标项目的招标人，应当按照有关规定及时公开发布政府采购项目、招标项目等信息，提高政府采购、招标工作的透明度。
按明文援引核对办理
-/
def check_0905180b55ea_16 : Rule :=
  ⟨"政府采购的采购人、相关代理机构以及依法应当进行招标投标项目的招标人，应当", "按照", "有关规定", "及时公开发布政府采购项目、招标项目等信息，提高政府采购、招标工作的透明度", .direct⟩
theorem rule_0905180b55ea_16 (e : Evidence) :
    review check_0905180b55ea_16 e = success check_0905180b55ea_16.mode ↔
    e.scope check_0905180b55ea_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0905180b55ea_16.authority = .yes ∧ e.version check_0905180b55ea_16.authority = .yes ∧
    route check_0905180b55ea_16 e = .yes ∧ e.performed check_0905180b55ea_16.act = .yes ∧
    e.conformity check_0905180b55ea_16.authority check_0905180b55ea_16.act = .yes :=
  success_iff check_0905180b55ea_16 e
example : tests check_0905180b55ea_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区水工程管理保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd8f461c58
原文节选
第八条（节选）　管理范围内的土地所有权或者使用权属于集体的或者使用权属于个人的，按照国家和自治区有关法律、法规的规定办理征地和权属变更手续。
按明文援引核对办理
-/
def check_8611bd47808c_8 : Rule :=
  ⟨"管理范围内的土地所有权或者使用权属于集体的或者使用权属于个人的，", "按照", "国家和自治区有关法律、法规的规定", "办理征地和权属变更手续", .direct⟩
theorem rule_8611bd47808c_8 (e : Evidence) :
    review check_8611bd47808c_8 e = success check_8611bd47808c_8.mode ↔
    e.scope check_8611bd47808c_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8611bd47808c_8.authority = .yes ∧ e.version check_8611bd47808c_8.authority = .yes ∧
    route check_8611bd47808c_8 e = .yes ∧ e.performed check_8611bd47808c_8.act = .yes ∧
    e.conformity check_8611bd47808c_8.authority check_8611bd47808c_8.act = .yes :=
  success_iff check_8611bd47808c_8 e
example : tests check_8611bd47808c_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第二十条（节选）　核发、变更、延期、撤销、注销测绘资质证书的程序依照《中华人民共和国行政许可法》和国家有关规定执行。
按明文援引核对办理
-/
def check_4b2772e0d3f8_20 : Rule :=
  ⟨"核发、变更、延期、撤销、注销测绘资质证书的程序", "依照", "《中华人民共和国行政许可法》和国家有关规定", "执行", .direct⟩
theorem rule_4b2772e0d3f8_20 (e : Evidence) :
    review check_4b2772e0d3f8_20 e = success check_4b2772e0d3f8_20.mode ↔
    e.scope check_4b2772e0d3f8_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4b2772e0d3f8_20.authority = .yes ∧ e.version check_4b2772e0d3f8_20.authority = .yes ∧
    route check_4b2772e0d3f8_20 e = .yes ∧ e.performed check_4b2772e0d3f8_20.act = .yes ∧
    e.conformity check_4b2772e0d3f8_20.authority check_4b2772e0d3f8_20.act = .yes :=
  success_iff check_4b2772e0d3f8_20 e
example : tests check_4b2772e0d3f8_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第十七条（节选）　业主大会应当代表和维护物业管理区域内全体业主在物业服务活动中的合法权益，依照法律、法规和业主大会议事规则的规定履行职责。
按明文援引核对办理
-/
def check_3a4804a65aff_17 : Rule :=
  ⟨"业主大会应当代表和维护物业管理区域内全体业主在物业服务活动中的合法权益，", "依照", "法律、法规和业主大会议事规则的规定", "履行职责", .direct⟩
theorem rule_3a4804a65aff_17 (e : Evidence) :
    review check_3a4804a65aff_17 e = success check_3a4804a65aff_17.mode ↔
    e.scope check_3a4804a65aff_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3a4804a65aff_17.authority = .yes ∧ e.version check_3a4804a65aff_17.authority = .yes ∧
    route check_3a4804a65aff_17 e = .yes ∧ e.performed check_3a4804a65aff_17.act = .yes ∧
    e.conformity check_3a4804a65aff_17.authority check_3a4804a65aff_17.act = .yes :=
  success_iff check_3a4804a65aff_17 e
example : tests check_3a4804a65aff_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第三十六条（节选）　业主代表的产生和资格审查参照本条例业主委员会委员候选人有关规定执行。
按参照援引核对办理
-/
def check_3a4804a65aff_36 : Rule :=
  ⟨"业主代表的产生和资格审查", "参照", "本条例业主委员会委员候选人有关规定", "执行", .analogous⟩
theorem rule_3a4804a65aff_36 (e : Evidence) :
    review check_3a4804a65aff_36 e = success check_3a4804a65aff_36.mode ↔
    e.scope check_3a4804a65aff_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3a4804a65aff_36.authority = .yes ∧ e.version check_3a4804a65aff_36.authority = .yes ∧
    route check_3a4804a65aff_36 e = .yes ∧ e.performed check_3a4804a65aff_36.act = .yes ∧
    e.conformity check_3a4804a65aff_36.authority check_3a4804a65aff_36.act = .yes :=
  success_iff check_3a4804a65aff_36 e
example : tests check_3a4804a65aff_36 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第五条（节选）　嘎查村民委员会和居民委员会依照法律和本条例规定开展精神卫生工作，并对所在地人民政府和有关部门开展精神卫生工作予以协助。
按明文援引核对办理
-/
def check_b498fa8ea938_5 : Rule :=
  ⟨"嘎查村民委员会和居民委员会", "依照", "法律和本条例规定", "开展精神卫生工作，并对所在地人民政府和有关部门开展精神卫生工作予以协助", .direct⟩
theorem rule_b498fa8ea938_5 (e : Evidence) :
    review check_b498fa8ea938_5 e = success check_b498fa8ea938_5.mode ↔
    e.scope check_b498fa8ea938_5.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b498fa8ea938_5.authority = .yes ∧ e.version check_b498fa8ea938_5.authority = .yes ∧
    route check_b498fa8ea938_5 e = .yes ∧ e.performed check_b498fa8ea938_5.act = .yes ∧
    e.conformity check_b498fa8ea938_5.authority check_b498fa8ea938_5.act = .yes :=
  success_iff check_b498fa8ea938_5 e
example : tests check_b498fa8ea938_5 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文节选
第二十三条（节选）　代表性传承人的评审、公示和认定，参照本条例有关非物质文化遗产代表性项目的评审程序和相关规定执行。
按参照援引核对办理
-/
def check_6aff1fe5dfaf_23 : Rule :=
  ⟨"代表性传承人的评审、公示和认定，", "参照", "本条例有关非物质文化遗产代表性项目的评审程序和相关规定", "执行", .analogous⟩
theorem rule_6aff1fe5dfaf_23 (e : Evidence) :
    review check_6aff1fe5dfaf_23 e = success check_6aff1fe5dfaf_23.mode ↔
    e.scope check_6aff1fe5dfaf_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6aff1fe5dfaf_23.authority = .yes ∧ e.version check_6aff1fe5dfaf_23.authority = .yes ∧
    route check_6aff1fe5dfaf_23 e = .yes ∧ e.performed check_6aff1fe5dfaf_23.act = .yes ∧
    e.conformity check_6aff1fe5dfaf_23.authority check_6aff1fe5dfaf_23.act = .yes :=
  success_iff check_6aff1fe5dfaf_23 e
example : tests check_6aff1fe5dfaf_23 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第二条（节选）　旗县级以上人民政府财政部门审查部门预算编制、监督部门预算执行，审计部门审计预算执行及决算，按照本条例的相关规定执行。
按明文援引核对办理
-/
def check_2d1d29bf5950_2 : Rule :=
  ⟨"旗县级以上人民政府财政部门审查部门预算编制、监督部门预算执行，审计部门审计预算执行及决算，", "按照", "本条例的相关规定", "执行", .direct⟩
theorem rule_2d1d29bf5950_2 (e : Evidence) :
    review check_2d1d29bf5950_2 e = success check_2d1d29bf5950_2.mode ↔
    e.scope check_2d1d29bf5950_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2d1d29bf5950_2.authority = .yes ∧ e.version check_2d1d29bf5950_2.authority = .yes ∧
    route check_2d1d29bf5950_2 e = .yes ∧ e.performed check_2d1d29bf5950_2.act = .yes ∧
    e.conformity check_2d1d29bf5950_2.authority check_2d1d29bf5950_2.act = .yes :=
  success_iff check_2d1d29bf5950_2 e
example : tests check_2d1d29bf5950_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文节选
第十条（节选）　高速公路经营权的取得和经营期限，按照国家和自治区有关规定执行。
按明文援引核对办理
-/
def check_3e52f676acb8_10 : Rule :=
  ⟨"高速公路经营权的取得和经营期限，", "按照", "国家和自治区有关规定", "执行", .direct⟩
theorem rule_3e52f676acb8_10 (e : Evidence) :
    review check_3e52f676acb8_10 e = success check_3e52f676acb8_10.mode ↔
    e.scope check_3e52f676acb8_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3e52f676acb8_10.authority = .yes ∧ e.version check_3e52f676acb8_10.authority = .yes ∧
    route check_3e52f676acb8_10 e = .yes ∧ e.performed check_3e52f676acb8_10.act = .yes ∧
    e.conformity check_3e52f676acb8_10.authority check_3e52f676acb8_10.act = .yes :=
  success_iff check_3e52f676acb8_10 e
example : tests check_3e52f676acb8_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
