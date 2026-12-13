import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第三十条（节选）　不动产灭失，当事人未申请注销登记的，不动产登记机构可以依据房屋管理、规划资源、海洋等部门提供的证明文件办理注销登记。
完整前件与可选分支
-/
def check_bf55877ae53a_30 : Rule :=
  ⟨"不动产灭失，当事人未申请注销登记的", "不动产登记机构可以依据房屋管理、规划资源、海洋等部门提供的证明文件办理注销登记", .option⟩
theorem rule_bf55877ae53a_30 (e : Evidence) :
    applyRule check_bf55877ae53a_30 e = result check_bf55877ae53a_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bf55877ae53a_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bf55877ae53a_30.response = .yes :=
  triggered_iff check_bf55877ae53a_30 e
example : tests check_bf55877ae53a_30 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第七十四条（节选）　街道办事处履行乡村振兴促进工作相关职责的，适用本条例关于乡镇人民政府的规定。
完整前件与适用依据分支
-/
def check_94f4eb59eabd_74 : Rule :=
  ⟨"街道办事处履行乡村振兴促进工作相关职责的", "适用本条例关于乡镇人民政府的规定", .referral⟩
theorem rule_94f4eb59eabd_74 (e : Evidence) :
    applyRule check_94f4eb59eabd_74 e = result check_94f4eb59eabd_74.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94f4eb59eabd_74.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94f4eb59eabd_74.response = .yes :=
  triggered_iff check_94f4eb59eabd_74 e
example : tests check_94f4eb59eabd_74 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第十三条（节选）　本市在制定地方性法规、政府规章以及重大政策、地方标准时，涉及长三角政务服务“一网通办”的，应当加强与江苏省、浙江省和安徽省的沟通与协作。
完整前件与应办分支
-/
def check_a03b36f81274_13 : Rule :=
  ⟨"本市在制定地方性法规、政府规章以及重大政策、地方标准时，涉及长三角政务服务“一网通办”的", "应当加强与江苏省、浙江省和安徽省的沟通与协作", .duty⟩
theorem rule_a03b36f81274_13 (e : Evidence) :
    applyRule check_a03b36f81274_13 e = result check_a03b36f81274_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a03b36f81274_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a03b36f81274_13.response = .yes :=
  triggered_iff check_a03b36f81274_13 e
example : tests check_a03b36f81274_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第四十六条（节选）　违反本条例规定，擅自或者未按批准的要求，在历史风貌区保护规划范围内或者优秀历史建筑的保护范围、周边建设控制范围内进行建设活动的，按照《上海市城乡规划条例》和《上海市拆除违法建筑若干规定》的有关规定处理。
完整前件与适用依据分支
-/
def check_2fb566997ab1_46 : Rule :=
  ⟨"违反本条例规定，擅自或者未按批准的要求，在历史风貌区保护规划范围内或者优秀历史建筑的保护范围、周边建设控制范围内进行建设活动的", "按照《上海市城乡规划条例》和《上海市拆除违法建筑若干规定》的有关规定处理", .referral⟩
theorem rule_2fb566997ab1_46 (e : Evidence) :
    applyRule check_2fb566997ab1_46 e = result check_2fb566997ab1_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2fb566997ab1_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2fb566997ab1_46.response = .yes :=
  triggered_iff check_2fb566997ab1_46 e
example : tests check_2fb566997ab1_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第二十六条（节选）　按照国家规定离休、退休、退职的归侨、侨眷获准出境定居的，按照国家有关规定享受的离休、退休、退职待遇不变。
完整前件与适用依据分支
-/
def check_ddbce27c6e02_26 : Rule :=
  ⟨"按照国家规定离休、退休、退职的归侨、侨眷获准出境定居的", "按照国家有关规定享受的离休、退休、退职待遇不变", .referral⟩
theorem rule_ddbce27c6e02_26 (e : Evidence) :
    applyRule check_ddbce27c6e02_26 e = result check_ddbce27c6e02_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ddbce27c6e02_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ddbce27c6e02_26.response = .yes :=
  triggered_iff check_ddbce27c6e02_26 e
example : tests check_ddbce27c6e02_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第五十八条（节选）　违反本办法有关规定的其他行为，《中华人民共和国残疾人保障法》和其他法律、行政法规已有处理规定的，从其规定。
完整前件与适用依据分支
-/
def check_017a46b6a220_58 : Rule :=
  ⟨"违反本办法有关规定的其他行为，《中华人民共和国残疾人保障法》和其他法律、行政法规已有处理规定的", "从其规定", .referral⟩
theorem rule_017a46b6a220_58 (e : Evidence) :
    applyRule check_017a46b6a220_58 e = result check_017a46b6a220_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_017a46b6a220_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_017a46b6a220_58.response = .yes :=
  triggered_iff check_017a46b6a220_58 e
example : tests check_017a46b6a220_58 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第四十五条（节选）　工会对违反本条例规定侵犯其合法权益的，有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼。
完整前件与行权分支
-/
def check_104aa92e6ec7_45 : Rule :=
  ⟨"工会对违反本条例规定侵犯其合法权益的", "有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼", .right⟩
theorem rule_104aa92e6ec7_45 (e : Evidence) :
    applyRule check_104aa92e6ec7_45 e = result check_104aa92e6ec7_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_104aa92e6ec7_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_104aa92e6ec7_45.response = .yes :=
  triggered_iff check_104aa92e6ec7_45 e
example : tests check_104aa92e6ec7_45 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第二条（节选）　烈士、少数民族、香港特别行政区居民、澳门特别行政区居民、台湾同胞、华侨和外国人的殡葬活动及其管理，国家和本市地方性法规另有规定的，按照规定执行。
完整前件与适用依据分支
-/
def check_39929d89fc2b_2 : Rule :=
  ⟨"烈士、少数民族、香港特别行政区居民、澳门特别行政区居民、台湾同胞、华侨和外国人的殡葬活动及其管理，国家和本市地方性法规另有规定的", "按照规定执行", .referral⟩
theorem rule_39929d89fc2b_2 (e : Evidence) :
    applyRule check_39929d89fc2b_2 e = result check_39929d89fc2b_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39929d89fc2b_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39929d89fc2b_2.response = .yes :=
  triggered_iff check_39929d89fc2b_2 e
example : tests check_39929d89fc2b_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第十七条（节选）　死者生前约定丧事承办人的，从其约定。
完整前件与适用依据分支
-/
def check_39929d89fc2b_17 : Rule :=
  ⟨"死者生前约定丧事承办人的", "从其约定", .referral⟩
theorem rule_39929d89fc2b_17 (e : Evidence) :
    applyRule check_39929d89fc2b_17 e = result check_39929d89fc2b_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39929d89fc2b_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39929d89fc2b_17.response = .yes :=
  triggered_iff check_39929d89fc2b_17 e
example : tests check_39929d89fc2b_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第十四条（节选）　申请人的请求明显缺乏基本事实、违背公序良俗，或者法律援助事项办结后，申请人以同一事实、理由和证据重复申请的，法律援助机构应当做好解释说明。
完整前件与应办分支
-/
def check_3d46e120560d_14 : Rule :=
  ⟨"申请人的请求明显缺乏基本事实、违背公序良俗，或者法律援助事项办结后，申请人以同一事实、理由和证据重复申请的", "法律援助机构应当做好解释说明", .duty⟩
theorem rule_3d46e120560d_14 (e : Evidence) :
    applyRule check_3d46e120560d_14 e = result check_3d46e120560d_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d46e120560d_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d46e120560d_14.response = .yes :=
  triggered_iff check_3d46e120560d_14 e
example : tests check_3d46e120560d_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第三十九条（节选）　违反本条例第十九条第二款、第二十七条、第二十八条、第三十条规定的，按照有关法律、法规处理。
完整前件与适用依据分支
-/
def check_8babb139263a_39 : Rule :=
  ⟨"违反本条例第十九条第二款、第二十七条、第二十八条、第三十条规定的", "按照有关法律、法规处理", .referral⟩
theorem rule_8babb139263a_39 (e : Evidence) :
    applyRule check_8babb139263a_39 e = result check_8babb139263a_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8babb139263a_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8babb139263a_39.response = .yes :=
  triggered_iff check_8babb139263a_39 e
example : tests check_8babb139263a_39 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第二十四条（节选）　生产、经营清真食品的企业和个体工商户不再生产、经营清真食品的，自不再生产、经营清真食品之日起，停止享有本条例规定的各项优惠。
完整前件与排除分支
-/
def check_75d74e810280_24 : Rule :=
  ⟨"生产、经营清真食品的企业和个体工商户不再生产、经营清真食品的", "自不再生产、经营清真食品之日起，停止享有本条例规定的各项优惠", .exclusion⟩
theorem rule_75d74e810280_24 (e : Evidence) :
    applyRule check_75d74e810280_24 e = result check_75d74e810280_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75d74e810280_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75d74e810280_24.response = .yes :=
  triggered_iff check_75d74e810280_24 e
example : tests check_75d74e810280_24 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第二十五条（节选）　违反本规定第四条，侵犯他人知识产权的，依照相关法律、法规处理。
完整前件与适用依据分支
-/
def check_c7d5c65f8696_25 : Rule :=
  ⟨"违反本规定第四条，侵犯他人知识产权的", "依照相关法律、法规处理", .referral⟩
theorem rule_c7d5c65f8696_25 (e : Evidence) :
    applyRule check_c7d5c65f8696_25 e = result check_c7d5c65f8696_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7d5c65f8696_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7d5c65f8696_25.response = .yes :=
  triggered_iff check_c7d5c65f8696_25 e
example : tests check_c7d5c65f8696_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第四十二条（节选）　鼓励临港新片区内存量产业用地提容增效，按照规划和产业导向，存量工业和仓储用地经批准提高容积率和增加地下空间的，不再增收土地价款。
完整前件与排除分支
-/
def check_cfdad18b2283_42 : Rule :=
  ⟨"鼓励临港新片区内存量产业用地提容增效，按照规划和产业导向，存量工业和仓储用地经批准提高容积率和增加地下空间的", "不再增收土地价款", .exclusion⟩
theorem rule_cfdad18b2283_42 (e : Evidence) :
    applyRule check_cfdad18b2283_42 e = result check_cfdad18b2283_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cfdad18b2283_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cfdad18b2283_42.response = .yes :=
  triggered_iff check_cfdad18b2283_42 e
example : tests check_cfdad18b2283_42 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
