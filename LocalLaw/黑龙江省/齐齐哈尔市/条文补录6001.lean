import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第三十条（节选）　市人民政府提出的法规案，应当经其全体会议或者常务会议讨论通过，并于常务委员会举行会议三十日前提交。
同案两步履行核对
-/
def check_10332f7df3b4_30 : Rule :=
  ⟨"市人民政府提出的法规案，应当", "经其全体会议或者常务会议讨论通过", "并", "于常务委员会举行会议三十日前提交", .must⟩
theorem rule_10332f7df3b4_30 (e : Evidence) :
    review check_10332f7df3b4_30 e = .met ↔ complete check_10332f7df3b4_30 e :=
  met_iff check_10332f7df3b4_30 e
example : tests check_10332f7df3b4_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第八条（节选）　物业管理区域内的各类配套建筑与设施设备，应当严格按照国家、省、市有关住宅小区规划、设计规范和工程标准进行建设，不得擅自改变用途。
同案履行及禁止核对
-/
def check_03e880ae9453_8 : Rule :=
  ⟨"物业管理区域内的各类配套建筑与设施设备，应当", "严格按照国家、省、市有关住宅小区规划、设计规范和工程标准进行建设", "不得", "擅自改变用途", .mustNot⟩
theorem rule_03e880ae9453_8 (e : Evidence) :
    review check_03e880ae9453_8 e = .met ↔ complete check_03e880ae9453_8 e :=
  met_iff check_03e880ae9453_8 e
example : tests check_03e880ae9453_8 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第二十一条（节选）　历史街区的保护，应当保持传统格局、历史风貌和空间尺度，不得改变与其相互依存的自然景观和环境。
同案履行及禁止核对
-/
def check_7677cf8e5ebb_21 : Rule :=
  ⟨"历史街区的保护，应当", "保持传统格局、历史风貌和空间尺度", "不得", "改变与其相互依存的自然景观和环境", .mustNot⟩
theorem rule_7677cf8e5ebb_21 (e : Evidence) :
    review check_7677cf8e5ebb_21 e = .met ↔ complete check_7677cf8e5ebb_21 e :=
  met_iff check_7677cf8e5ebb_21 e
example : tests check_7677cf8e5ebb_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第三十五条（节选）　城市道路占用费和城市道路挖掘修复费，应当专项用于道路养护、维修和管理，不得挪用和减免。
同案履行及禁止核对
-/
def check_a8236ae3b22d_35 : Rule :=
  ⟨"城市道路占用费和城市道路挖掘修复费，应当", "专项用于道路养护、维修和管理", "不得", "挪用和减免", .mustNot⟩
theorem rule_a8236ae3b22d_35 (e : Evidence) :
    review check_a8236ae3b22d_35 e = .met ↔ complete check_a8236ae3b22d_35 e :=
  met_iff check_a8236ae3b22d_35 e
example : tests check_a8236ae3b22d_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第二十四条（节选）　饲养的宠物在户外排泄粪便，饲养人或者管理人应当及时清除，不得影响环境卫生、干扰他人生活。
同案履行及禁止核对
-/
def check_6677b34f8a8a_24 : Rule :=
  ⟨"饲养的宠物在户外排泄粪便，饲养人或者管理人应当", "及时清除", "不得", "影响环境卫生、干扰他人生活", .mustNot⟩
theorem rule_6677b34f8a8a_24 (e : Evidence) :
    review check_6677b34f8a8a_24 e = .met ↔ complete check_6677b34f8a8a_24 e :=
  met_iff check_6677b34f8a8a_24 e
example : tests check_6677b34f8a8a_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第十三条（节选）　直接从地下或者江河、湖泊取水的单位和个人，应当向水行政主管部门申请领取取水许可证，并按照取水许可证的规定取水。
同案两步履行核对
-/
def check_a63113e4cea6_13 : Rule :=
  ⟨"直接从地下或者江河、湖泊取水的单位和个人，应当", "向水行政主管部门申请领取取水许可证", "并", "按照取水许可证的规定取水", .must⟩
theorem rule_a63113e4cea6_13 (e : Evidence) :
    review check_a63113e4cea6_13 e = .met ↔ complete check_a63113e4cea6_13 e :=
  met_iff check_a63113e4cea6_13 e
example : tests check_a63113e4cea6_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
