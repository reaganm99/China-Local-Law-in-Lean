import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第三十四条（节选）　犬只死亡的，养犬人应当将死亡犬只送至病死动物收集点或者无害化处理场所进行收集处理，不得随意抛弃或者掩埋。
同案履行及禁止核对
-/
def check_6b7c0005acd7_34 : Rule :=
  ⟨"犬只死亡的，养犬人应当", "将死亡犬只送至病死动物收集点或者无害化处理场所进行收集处理", "不得", "随意抛弃或者掩埋", .mustNot⟩
theorem rule_6b7c0005acd7_34 (e : Evidence) :
    review check_6b7c0005acd7_34 e = .met ↔ complete check_6b7c0005acd7_34 e :=
  met_iff check_6b7c0005acd7_34 e
example : tests check_6b7c0005acd7_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第三十二条（节选）　村（居）民委员会、物业服务企业对本区域内的违法建设行为，应当予以劝阻，并及时向城市管理和行政执法主管部门、镇人民政府或者街道办事处报告。
同案两步履行核对
-/
def check_06f1855bafa6_32 : Rule :=
  ⟨"村（居）民委员会、物业服务企业对本区域内的违法建设行为，应当", "予以劝阻", "并", "及时向城市管理和行政执法主管部门、镇人民政府或者街道办事处报告", .must⟩
theorem rule_06f1855bafa6_32 (e : Evidence) :
    review check_06f1855bafa6_32 e = .met ↔ complete check_06f1855bafa6_32 e :=
  met_iff check_06f1855bafa6_32 e
example : tests check_06f1855bafa6_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第十三条（节选）　农村居民建住宅，应当使用原有宅基地和村内空闲地及经批准的规划用地，不得占用基本农田。
同案履行及禁止核对
-/
def check_ec16154cc421_13 : Rule :=
  ⟨"农村居民建住宅，应当", "使用原有宅基地和村内空闲地及经批准的规划用地", "不得", "占用基本农田", .mustNot⟩
theorem rule_ec16154cc421_13 (e : Evidence) :
    review check_ec16154cc421_13 e = .met ↔ complete check_ec16154cc421_13 e :=
  met_iff check_ec16154cc421_13 e
example : tests check_ec16154cc421_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第十五条（节选）　在城市建成区道路上行驶的机动车，应当保持车容整洁，不得带泥行驶。
同案履行及禁止核对
-/
def check_a8d377d02356_15 : Rule :=
  ⟨"在城市建成区道路上行驶的机动车，应当", "保持车容整洁", "不得", "带泥行驶", .mustNot⟩
theorem rule_a8d377d02356_15 (e : Evidence) :
    review check_a8d377d02356_15 e = .met ↔ complete check_a8d377d02356_15 e :=
  met_iff check_a8d377d02356_15 e
example : tests check_a8d377d02356_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
