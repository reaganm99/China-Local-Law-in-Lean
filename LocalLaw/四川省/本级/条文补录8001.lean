import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第四十一条（节选）　违反本实施办法规定的行为,法律、法规已有处罚规定的,从其规定。
另有规定援引核对
-/
def check_971ca9ff90e5_41 : Rule :=
  ⟨"违反本实施办法规定的行为,", "法律、法规已有处罚规定", "的,从其规定", .law, [.regulation], true⟩
theorem rule_971ca9ff90e5_41 (e : Evidence) :
    review check_971ca9ff90e5_41 e = branch check_971ca9ff90e5_41 ↔ matched check_971ca9ff90e5_41 e :=
  branch_iff check_971ca9ff90e5_41 e
example : tests check_971ca9ff90e5_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第二十二条（节选）　除法律、法规、规章另有规定外，任何部门或者单位不得对台湾同胞投资企业进行检查，不得强制或者变相强制台湾同胞投资企业参加各类培训、评比、鉴定、考核、赞助、捐献财物等活动，不得向台湾同胞投资企业摊派或者另立收费项目、提高收费标准。
另有规定例外核对
-/
def check_831bb188b522_22 : Rule :=
  ⟨"除", "法律、法规、规章另有规定", "外，任何部门或者单位不得对台湾同胞投资企业进行检查，不得强制或者变相强制台湾同胞投资企业参加各类培训、评比、鉴定、考核、赞助、捐献财物等活动，不得向台湾同胞投资企业摊派或者另立收费项目、提高收费标准", .law, [.regulation, .rules], false⟩
theorem rule_831bb188b522_22 (e : Evidence) :
    review check_831bb188b522_22 e = branch check_831bb188b522_22 ↔ matched check_831bb188b522_22 e :=
  branch_iff check_831bb188b522_22 e
example : tests check_831bb188b522_22 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第三十六条（节选）　双方另有约定的除外。
另有约定例外核对
-/
def check_b7a8eaecd83d_36 : Rule :=
  ⟨"", "双方另有约定", "的除外", .agreement, [], false⟩
theorem rule_b7a8eaecd83d_36 (e : Evidence) :
    review check_b7a8eaecd83d_36 e = branch check_b7a8eaecd83d_36 ↔ matched check_b7a8eaecd83d_36 e :=
  branch_iff check_b7a8eaecd83d_36 e
example : tests check_b7a8eaecd83d_36 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第十七条（节选）　设立村民代表会议的村，新一届村民委员会选举产生后，应当及时召集村民会议，提出向村民代表会议授权的事项、范围和期限，提请村民会议讨论通过，但法律另有规定的除外。
另有规定例外核对
-/
def check_e485c6895669_17 : Rule :=
  ⟨"设立村民代表会议的村，新一届村民委员会选举产生后，应当及时召集村民会议，提出向村民代表会议授权的事项、范围和期限，提请村民会议讨论通过，但", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_e485c6895669_17 (e : Evidence) :
    review check_e485c6895669_17 e = branch check_e485c6895669_17 ↔ matched check_e485c6895669_17 e :=
  branch_iff check_e485c6895669_17 e
example : tests check_e485c6895669_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第二条（节选）　法律、法规对企业和企业经营者权益保护有规定的，从其规定。
另有规定援引核对
-/
def check_858059421c4d_2 : Rule :=
  ⟨"", "法律、法规对企业和企业经营者权益保护有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_858059421c4d_2 (e : Evidence) :
    review check_858059421c4d_2 e = branch check_858059421c4d_2 ↔ matched check_858059421c4d_2 e :=
  branch_iff check_858059421c4d_2 e
example : tests check_858059421c4d_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第二十四条（节选）　除法律、法规另有规定外，市场主体迁移后其持有的有效许可证件不再重复办理。
另有规定例外核对
-/
def check_09cb5b8524e2_24 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，市场主体迁移后其持有的有效许可证件不再重复办理", .law, [.regulation], false⟩
theorem rule_09cb5b8524e2_24 (e : Evidence) :
    review check_09cb5b8524e2_24 e = branch check_09cb5b8524e2_24 ↔ matched check_09cb5b8524e2_24 e :=
  branch_iff check_09cb5b8524e2_24 e
example : tests check_09cb5b8524e2_24 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第五十四条（节选）　除法律、法规另有规定外，县级以上地方人民政府及其有关部门签发的电子证照应当实时归集到省电子证照库，确保数据完整、安全、准确。
另有规定例外核对
-/
def check_09cb5b8524e2_54 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，县级以上地方人民政府及其有关部门签发的电子证照应当实时归集到省电子证照库，确保数据完整、安全、准确", .law, [.regulation], false⟩
theorem rule_09cb5b8524e2_54 (e : Evidence) :
    review check_09cb5b8524e2_54 e = branch check_09cb5b8524e2_54 ↔ matched check_09cb5b8524e2_54 e :=
  branch_iff check_09cb5b8524e2_54 e
example : tests check_09cb5b8524e2_54 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第六十五条（节选）　确需采取普遍停产停业等措施的，应当提前书面通知企业或者向社会公告，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_09cb5b8524e2_65 : Rule :=
  ⟨"确需采取普遍停产停业等措施的，应当提前书面通知企业或者向社会公告，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_09cb5b8524e2_65 (e : Evidence) :
    review check_09cb5b8524e2_65 e = branch check_09cb5b8524e2_65 ↔ matched check_09cb5b8524e2_65 e :=
  branch_iff check_09cb5b8524e2_65 e
example : tests check_09cb5b8524e2_65 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第六十条（节选）　在本省行政区域内的外国人、无国籍人、外国组织可以参照本条例规定接受公共法律服务，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_711c07427cd1_60 : Rule :=
  ⟨"在本省行政区域内的外国人、无国籍人、外国组织可以参照本条例规定接受公共法律服务，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_711c07427cd1_60 (e : Evidence) :
    review check_711c07427cd1_60 e = branch check_711c07427cd1_60 ↔ matched check_711c07427cd1_60 e :=
  branch_iff check_711c07427cd1_60 e
example : tests check_711c07427cd1_60 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第十七条（节选）　种子生产经营者应当申请取得种子生产经营许可证，法律另有规定的除外。
另有规定例外核对
-/
def check_8eec834cef52_17 : Rule :=
  ⟨"种子生产经营者应当申请取得种子生产经营许可证，", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_8eec834cef52_17 (e : Evidence) :
    review check_8eec834cef52_17 e = branch check_8eec834cef52_17 ↔ matched check_8eec834cef52_17 e :=
  branch_iff check_8eec834cef52_17 e
example : tests check_8eec834cef52_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第三十一条（节选）　除法律、法规另有规定外，任何单位和个人不得强制或者变相强制华侨投资者和华侨投资企业参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向华侨投资者和华侨投资企业收费或者变相收费。
另有规定例外核对
-/
def check_3b792411e3e0_31 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何单位和个人不得强制或者变相强制华侨投资者和华侨投资企业参加评比、达标、表彰、培训、考核、考试以及类似活动，不得借前述活动向华侨投资者和华侨投资企业收费或者变相收费", .law, [.regulation], false⟩
theorem rule_3b792411e3e0_31 (e : Evidence) :
    review check_3b792411e3e0_31 e = branch check_3b792411e3e0_31 ↔ matched check_3b792411e3e0_31 e :=
  branch_iff check_3b792411e3e0_31 e
example : tests check_3b792411e3e0_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第二条（节选）　国务院各部门直接管理的招标投标项目，国家另有规定的从其规定。
另有规定援引核对
-/
def check_14484e8f536d_2 : Rule :=
  ⟨"国务院各部门直接管理的招标投标项目，", "国家另有规定", "的从其规定", .state, [], true⟩
theorem rule_14484e8f536d_2 (e : Evidence) :
    review check_14484e8f536d_2 e = branch check_14484e8f536d_2 ↔ matched check_14484e8f536d_2 e :=
  branch_iff check_14484e8f536d_2 e
example : tests check_14484e8f536d_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第二十三条（节选）　除法律法规另有规定外，专项规划由同级地方人民政府审批。
另有规定例外核对
-/
def check_8797dac80494_23 : Rule :=
  ⟨"除", "法律法规另有规定", "外，专项规划由同级地方人民政府审批", .law, [.regulation], false⟩
theorem rule_8797dac80494_23 (e : Evidence) :
    review check_8797dac80494_23 e = branch check_8797dac80494_23 ↔ matched check_8797dac80494_23 e :=
  branch_iff check_8797dac80494_23 e
example : tests check_8797dac80494_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第二条（节选）　法律、行政法规对宗教事务活动及其管理已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_41b71eea06fb_2 : Rule :=
  ⟨"", "法律、行政法规对宗教事务活动及其管理已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_41b71eea06fb_2 (e : Evidence) :
    review check_41b71eea06fb_2 e = branch check_41b71eea06fb_2 ↔ matched check_41b71eea06fb_2 e :=
  branch_iff check_41b71eea06fb_2 e
example : tests check_41b71eea06fb_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第二条（节选）　法律、行政法规另有规定的从其规定。
另有规定援引核对
-/
def check_2ec83db58aa3_2 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的从其规定", .law, [.administrative], true⟩
theorem rule_2ec83db58aa3_2 (e : Evidence) :
    review check_2ec83db58aa3_2 e = branch check_2ec83db58aa3_2 ↔ matched check_2ec83db58aa3_2 e :=
  branch_iff check_2ec83db58aa3_2 e
example : tests check_2ec83db58aa3_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第四条（节选）　法律、法规对川剧保护传承对象中属于文物、档案、历史建筑、数据等另有规定的，从其规定。
另有规定援引核对
-/
def check_4f733ee067d6_4 : Rule :=
  ⟨"", "法律、法规对川剧保护传承对象中属于文物、档案、历史建筑、数据等另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_4f733ee067d6_4 (e : Evidence) :
    review check_4f733ee067d6_4 e = branch check_4f733ee067d6_4 ↔ matched check_4f733ee067d6_4 e :=
  branch_iff check_4f733ee067d6_4 e
example : tests check_4f733ee067d6_4 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第十五条（节选）　本条例另有规定的除外。
另有规定例外核对
-/
def check_94f90ffcbcdb_15 : Rule :=
  ⟨"", "本条例另有规定", "的除外", .current, [], false⟩
theorem rule_94f90ffcbcdb_15 (e : Evidence) :
    review check_94f90ffcbcdb_15 e = branch check_94f90ffcbcdb_15 ↔ matched check_94f90ffcbcdb_15 e :=
  branch_iff check_94f90ffcbcdb_15 e
example : tests check_94f90ffcbcdb_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第六十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_183c35c39f87_68 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_183c35c39f87_68 (e : Evidence) :
    review check_183c35c39f87_68 e = branch check_183c35c39f87_68 ↔ matched check_183c35c39f87_68 e :=
  branch_iff check_183c35c39f87_68 e
example : tests check_183c35c39f87_68 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第二条（节选）　有关法律法规对饮用水水源保护区、自然保护区等特殊区域另有规定的，适用其规定。
另有规定援引核对
-/
def check_faf4e3e98b56_2 : Rule :=
  ⟨"", "有关法律法规对饮用水水源保护区、自然保护区等特殊区域另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_faf4e3e98b56_2 (e : Evidence) :
    review check_faf4e3e98b56_2 e = branch check_faf4e3e98b56_2 ↔ matched check_faf4e3e98b56_2 e :=
  branch_iff check_faf4e3e98b56_2 e
example : tests check_faf4e3e98b56_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第三条（节选）　法律、行政法规另有规定的从其规定。
另有规定援引核对
-/
def check_c5d6f5f885ee_3 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的从其规定", .law, [.administrative], true⟩
theorem rule_c5d6f5f885ee_3 (e : Evidence) :
    review check_c5d6f5f885ee_3 e = branch check_c5d6f5f885ee_3 ↔ matched check_c5d6f5f885ee_3 e :=
  branch_iff check_c5d6f5f885ee_3 e
example : tests check_c5d6f5f885ee_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第十四条（节选）　液化天然气瓶组气化站、压缩天然气瓶组供气站及其内部供气管网的规划建设应当符合国家相关规定，不得在城镇燃气管网已覆盖范围内规划新建，但是法律法规另有规定的除外；
另有规定例外核对
-/
def check_ce5c5d4d2554_14 : Rule :=
  ⟨"液化天然气瓶组气化站、压缩天然气瓶组供气站及其内部供气管网的规划建设应当符合国家相关规定，不得在城镇燃气管网已覆盖范围内规划新建，但是", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_ce5c5d4d2554_14 (e : Evidence) :
    review check_ce5c5d4d2554_14 e = branch check_ce5c5d4d2554_14 ↔ matched check_ce5c5d4d2554_14 e :=
  branch_iff check_ce5c5d4d2554_14 e
example : tests check_ce5c5d4d2554_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第四十八条（节选）　合同另有约定的除外。
另有约定例外核对
-/
def check_ce5c5d4d2554_48 : Rule :=
  ⟨"", "合同另有约定", "的除外", .agreement, [], false⟩
theorem rule_ce5c5d4d2554_48 (e : Evidence) :
    review check_ce5c5d4d2554_48 e = branch check_ce5c5d4d2554_48 ↔ matched check_ce5c5d4d2554_48 e :=
  branch_iff check_ce5c5d4d2554_48 e
example : tests check_ce5c5d4d2554_48 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第十三条（节选）　除法律、行政法规另有规定外，科技成果完成单位可以与职务科技成果的完成人就知识产权归属、转移转化和收益等进行约定。
另有规定例外核对
-/
def check_679f42f8e08b_13 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，科技成果完成单位可以与职务科技成果的完成人就知识产权归属、转移转化和收益等进行约定", .law, [.administrative], false⟩
theorem rule_679f42f8e08b_13 (e : Evidence) :
    review check_679f42f8e08b_13 e = branch check_679f42f8e08b_13 ↔ matched check_679f42f8e08b_13 e :=
  branch_iff check_679f42f8e08b_13 e
example : tests check_679f42f8e08b_13 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第五十三条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_cce8bf4aba01_53 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_cce8bf4aba01_53 (e : Evidence) :
    review check_cce8bf4aba01_53 e = branch check_cce8bf4aba01_53 ↔ matched check_cce8bf4aba01_53 e :=
  branch_iff check_cce8bf4aba01_53 e
example : tests check_cce8bf4aba01_53 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第四十五条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_626c251a338b_45 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_626c251a338b_45 (e : Evidence) :
    review check_626c251a338b_45 e = branch check_626c251a338b_45 ↔ matched check_626c251a338b_45 e :=
  branch_iff check_626c251a338b_45 e
example : tests check_626c251a338b_45 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第二条（节选）　法律、法规对红色资源中涉及的英雄烈士保护、文物保护、历史文化街区和历史建筑保护以及档案管理等有规定的，从其规定。
另有规定援引核对
-/
def check_0896c3aaf8a9_2 : Rule :=
  ⟨"", "法律、法规对红色资源中涉及的英雄烈士保护、文物保护、历史文化街区和历史建筑保护以及档案管理等有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_0896c3aaf8a9_2 (e : Evidence) :
    review check_0896c3aaf8a9_2 e = branch check_0896c3aaf8a9_2 ↔ matched check_0896c3aaf8a9_2 e :=
  branch_iff check_0896c3aaf8a9_2 e
example : tests check_0896c3aaf8a9_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第二十三条（节选）　国家另有规定的除外。
另有规定例外核对
-/
def check_931a7814ace7_23 : Rule :=
  ⟨"", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_931a7814ace7_23 (e : Evidence) :
    review check_931a7814ace7_23 e = branch check_931a7814ace7_23 ↔ matched check_931a7814ace7_23 e :=
  branch_iff check_931a7814ace7_23 e
example : tests check_931a7814ace7_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第二十三条（节选）　八十周岁以上老年人可以无条件随子女迁移户口，六十周岁以上孤寡老年人投靠愿意赡养的近亲属的，可以自愿随近亲属迁移户口，迁入的老年人享受迁入地基本公共服务，国家另有规定的除外。
另有规定例外核对
-/
def check_8a406e4094cf_23 : Rule :=
  ⟨"八十周岁以上老年人可以无条件随子女迁移户口，六十周岁以上孤寡老年人投靠愿意赡养的近亲属的，可以自愿随近亲属迁移户口，迁入的老年人享受迁入地基本公共服务，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_8a406e4094cf_23 (e : Evidence) :
    review check_8a406e4094cf_23 e = branch check_8a406e4094cf_23 ↔ matched check_8a406e4094cf_23 e :=
  branch_iff check_8a406e4094cf_23 e
example : tests check_8a406e4094cf_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第三十五条（节选）　非营利性养老机构，经有关部门依法认定同意变更为营利性养老机构的，其养老服务设施建设用地经有关人民政府批准后，可以办理协议出让、租赁土地手续，补缴土地出让金、租金，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_8a406e4094cf_35 : Rule :=
  ⟨"非营利性养老机构，经有关部门依法认定同意变更为营利性养老机构的，其养老服务设施建设用地经有关人民政府批准后，可以办理协议出让、租赁土地手续，补缴土地出让金、租金，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_8a406e4094cf_35 (e : Evidence) :
    review check_8a406e4094cf_35 e = branch check_8a406e4094cf_35 ↔ matched check_8a406e4094cf_35 e :=
  branch_iff check_8a406e4094cf_35 e
example : tests check_8a406e4094cf_35 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第二条（节选）　法律、行政法规对机关和事业单位工作人员专门培训有规定的，适用其规定。
另有规定援引核对
-/
def check_3198c03cb11b_2 : Rule :=
  ⟨"", "法律、行政法规对机关和事业单位工作人员专门培训有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_3198c03cb11b_2 (e : Evidence) :
    review check_3198c03cb11b_2 e = branch check_3198c03cb11b_2 ↔ matched check_3198c03cb11b_2 e :=
  branch_iff check_3198c03cb11b_2 e
example : tests check_3198c03cb11b_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第二条（节选）　有关法律、法规对饮用水水源保护区、自然保护地等特殊区域另有规定的适用其规定。
另有规定援引核对
-/
def check_f328f43bb027_2 : Rule :=
  ⟨"", "有关法律、法规对饮用水水源保护区、自然保护地等特殊区域另有规定", "的适用其规定", .law, [.regulation], true⟩
theorem rule_f328f43bb027_2 (e : Evidence) :
    review check_f328f43bb027_2 e = branch check_f328f43bb027_2 ↔ matched check_f328f43bb027_2 e :=
  branch_iff check_f328f43bb027_2 e
example : tests check_f328f43bb027_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第二十一条（节选）　邮政企业及其从业人员不得向任何单位或个人泄露用户使用邮政服务的信息，法律另有规定的除外。
另有规定例外核对
-/
def check_128215ca4c03_21 : Rule :=
  ⟨"邮政企业及其从业人员不得向任何单位或个人泄露用户使用邮政服务的信息，", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_128215ca4c03_21 (e : Evidence) :
    review check_128215ca4c03_21 e = branch check_128215ca4c03_21 ↔ matched check_128215ca4c03_21 e :=
  branch_iff check_128215ca4c03_21 e
example : tests check_128215ca4c03_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第五十五条（节选）　法律、行政法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_48c372b2187b_55 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_48c372b2187b_55 (e : Evidence) :
    review check_48c372b2187b_55 e = branch check_48c372b2187b_55 ↔ matched check_48c372b2187b_55 e :=
  branch_iff check_48c372b2187b_55 e
example : tests check_48c372b2187b_55 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第六十二条（节选）　对传统医药、传统工艺美术等的保护，法律、行政法规另有规定的，依照其规定。
另有规定援引核对
-/
def check_250e377c926c_62 : Rule :=
  ⟨"对传统医药、传统工艺美术等的保护，", "法律、行政法规另有规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_250e377c926c_62 (e : Evidence) :
    review check_250e377c926c_62 e = branch check_250e377c926c_62 ↔ matched check_250e377c926c_62 e :=
  branch_iff check_250e377c926c_62 e
example : tests check_250e377c926c_62 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第十一条（节选）　除国家另有规定外，示范区出让国有土地使用权的各项收入应当作为示范区基础设施建设资金实行专项管理。
另有规定例外核对
-/
def check_98d30541d00d_11 : Rule :=
  ⟨"除", "国家另有规定", "外，示范区出让国有土地使用权的各项收入应当作为示范区基础设施建设资金实行专项管理", .state, [], false⟩
theorem rule_98d30541d00d_11 (e : Evidence) :
    review check_98d30541d00d_11 e = branch check_98d30541d00d_11 ↔ matched check_98d30541d00d_11 e :=
  branch_iff check_98d30541d00d_11 e
example : tests check_98d30541d00d_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

end LocalLaw.Supplement
