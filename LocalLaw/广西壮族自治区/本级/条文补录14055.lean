import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
另有规定援引核对
-/
def check_b689571f0aea_2 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_b689571f0aea_2 (e : Evidence) :
    review check_b689571f0aea_2 e = branch check_b689571f0aea_2 ↔ matched check_b689571f0aea_2 e :=
  branch_iff check_b689571f0aea_2 e
example : tests check_b689571f0aea_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第十六条（节选）　市场主体同意适用电子送达方式的，在国家企业信用信息公示系统中填写的电子邮箱、传真号、手机号等视为电子法律文书送达地址，但法律法规另有规定的除外。
另有规定例外核对
-/
def check_07de1756cc35_16 : Rule :=
  ⟨"市场主体同意适用电子送达方式的，在国家企业信用信息公示系统中填写的电子邮箱、传真号、手机号等视为电子法律文书送达地址，但", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_07de1756cc35_16 (e : Evidence) :
    review check_07de1756cc35_16 e = branch check_07de1756cc35_16 ↔ matched check_07de1756cc35_16 e :=
  branch_iff check_07de1756cc35_16 e
example : tests check_07de1756cc35_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第四十五条（节选）　已经完成区域评估的，不再对区域内的建设项目提出单独评估要求，但国家另有规定的除外。
另有规定例外核对
-/
def check_07de1756cc35_45 : Rule :=
  ⟨"已经完成区域评估的，不再对区域内的建设项目提出单独评估要求，但", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_07de1756cc35_45 (e : Evidence) :
    review check_07de1756cc35_45 e = branch check_07de1756cc35_45 ↔ matched check_07de1756cc35_45 e :=
  branch_iff check_07de1756cc35_45 e
example : tests check_07de1756cc35_45 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第三十五条（节选）　违反本条例规定,法律、法规已有法律责任规定的,从其规定。
另有规定援引核对
-/
def check_a762b80d8c52_35 : Rule :=
  ⟨"违反本条例规定,", "法律、法规已有法律责任规定", "的,从其规定", .law, [.regulation], true⟩
theorem rule_a762b80d8c52_35 (e : Evidence) :
    review check_a762b80d8c52_35 e = branch check_a762b80d8c52_35 ↔ matched check_a762b80d8c52_35 e :=
  branch_iff check_a762b80d8c52_35 e
example : tests check_a762b80d8c52_35 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广西壮族自治区实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284177bd00f5
原文节选
第三十九条（节选）　违反本办法规定的行为,法律、行政法规已有法律责任规定的,从其规定。
另有规定援引核对
-/
def check_a840c81e489b_39 : Rule :=
  ⟨"违反本办法规定的行为,", "法律、行政法规已有法律责任规定", "的,从其规定", .law, [.administrative], true⟩
theorem rule_a840c81e489b_39 (e : Evidence) :
    review check_a840c81e489b_39 e = branch check_a840c81e489b_39 ↔ matched check_a840c81e489b_39 e :=
  branch_iff check_a840c81e489b_39 e
example : tests check_a840c81e489b_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第三十一条（节选）　国家另有规定的，从其规定。
另有规定援引核对
-/
def check_33235bf33820_31 : Rule :=
  ⟨"", "国家另有规定", "的，从其规定", .state, [], true⟩
theorem rule_33235bf33820_31 (e : Evidence) :
    review check_33235bf33820_31 e = branch check_33235bf33820_31 ↔ matched check_33235bf33820_31 e :=
  branch_iff check_33235bf33820_31 e
example : tests check_33235bf33820_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第十二条（节选）　从事海洋环境调查、监测的单位和个人应当向所在地的沿海县级以上人民政府海洋行政主管部门备案，国家另有规定的除外。
另有规定例外核对
-/
def check_14f0bb271a82_12 : Rule :=
  ⟨"从事海洋环境调查、监测的单位和个人应当向所在地的沿海县级以上人民政府海洋行政主管部门备案，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_14f0bb271a82_12 (e : Evidence) :
    review check_14f0bb271a82_12 e = branch check_14f0bb271a82_12 ↔ matched check_14f0bb271a82_12 e :=
  branch_iff check_14f0bb271a82_12 e
example : tests check_14f0bb271a82_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第三十三条（节选）　铺设管道、管线等公用设施的费用不得由消费者负担，法律、法规另有规定的除外；
另有规定例外核对
-/
def check_806d2f66e240_33 : Rule :=
  ⟨"铺设管道、管线等公用设施的费用不得由消费者负担，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_806d2f66e240_33 (e : Evidence) :
    review check_806d2f66e240_33 e = branch check_806d2f66e240_33 ↔ matched check_806d2f66e240_33 e :=
  branch_iff check_806d2f66e240_33 e
example : tests check_806d2f66e240_33 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第三十七条（节选）　法律、法规另有规定的，从其规定。
另有规定援引核对
-/
def check_0e9ac936dafa_37 : Rule :=
  ⟨"", "法律、法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_0e9ac936dafa_37 (e : Evidence) :
    review check_0e9ac936dafa_37 e = branch check_0e9ac936dafa_37 ↔ matched check_0e9ac936dafa_37 e :=
  branch_iff check_0e9ac936dafa_37 e
example : tests check_0e9ac936dafa_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
