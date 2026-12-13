import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第三十八条（节选）　市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及县、区人民代表大会常务委员会可以向市人民代表大会常务委员会提出解释法规的要求：（一）需要进一步明确具体含义的；（二）实施后出现新的情况，需要明确适用依据的。
择一事由和适用性核对
-/
def check_d12bfe2853d5_38 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及县、区人民代表大会常务委员会可以向市人民代表大会常务委员会提出解释法规的要求：", .trigger, "需要进一步明确具体含义的", "实施后出现新的情况，需要明确适用依据的", []⟩
theorem rule_d12bfe2853d5_38 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d12bfe2853d5_38 s xs = hit check_d12bfe2853d5_38.mode ↔
      s = .yes ∧ xs.length = count check_d12bfe2853d5_38 ∧ witness check_d12bfe2853d5_38.mode ∈ xs :=
  hit_iff check_d12bfe2853d5_38 s xs
example : tests check_d12bfe2853d5_38 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第二十九条（节选）　禁止从事下列产生噪声的活动：（一）在城市市区街道、广场等公共场所和居民区使用高分贝音响器材，干扰周围居民生活休息；（二）商业经营活动中，使用高音喇叭或者采取其他发出高噪声的方式招揽顾客等造成环境噪声污染；（三）市区临街门面、道路、公共场地使用发电机、切割机等设备造成环境噪声污染；（四）十二时至十四时、二十二时至次日六时期间在居民区进行建筑施工作业。
逐项禁止与行为发生核对
-/
def check_46977e581c83_29 : Rule :=
  ⟨"禁止从事下列产生噪声的活动：", .ban, "在城市市区街道、广场等公共场所和居民区使用高分贝音响器材，干扰周围居民生活休息", "商业经营活动中，使用高音喇叭或者采取其他发出高噪声的方式招揽顾客等造成环境噪声污染", ["市区临街门面、道路、公共场地使用发电机、切割机等设备造成环境噪声污染",
   "十二时至十四时、二十二时至次日六时期间在居民区进行建筑施工作业"]⟩
theorem rule_46977e581c83_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_46977e581c83_29 s xs = hit check_46977e581c83_29.mode ↔
      s = .yes ∧ xs.length = count check_46977e581c83_29 ∧ witness check_46977e581c83_29.mode ∈ xs :=
  hit_iff check_46977e581c83_29 s xs
example : tests check_46977e581c83_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第二十条（节选）　市政设施管理机构应当根据市政设施的养护、维修技术规范，履行管理职能，并遵守下列规定：（一）负责对市政设施定期养护、巡查，发现损坏、缺失的，及时组织维修、补缺；（二）施工现场应当设置明显标志和采取安全措施；（三）施工应当避开交通高峰期，确保行人和车辆安全通行。
逐项履行和适用性核对
-/
def check_060a05c4725d_20 : Rule :=
  ⟨"市政设施管理机构应当根据市政设施的养护、维修技术规范，履行管理职能，并遵守下列规定：", .joint, "负责对市政设施定期养护、巡查，发现损坏、缺失的，及时组织维修、补缺", "施工现场应当设置明显标志和采取安全措施", ["施工应当避开交通高峰期，确保行人和车辆安全通行"]⟩
theorem rule_060a05c4725d_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_060a05c4725d_20 s xs = hit check_060a05c4725d_20.mode ↔
      s = .yes ∧ xs.length = count check_060a05c4725d_20 ∧ witness check_060a05c4725d_20.mode ∈ xs :=
  hit_iff check_060a05c4725d_20 s xs
example : tests check_060a05c4725d_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第三十二条（节选）　退役士兵符合下列条件之一的，由市、县、区人民政府安排工作：（一）士官服现役满十二年的；（二）服现役期间平时荣获二等功以上奖励或者战时荣获三等功以上奖励的；（三）因战致残被评定为五级至八级残疾等级的；（四）是烈士子女的。
择一事由和适用性核对
-/
def check_1733519e77a0_32 : Rule :=
  ⟨"退役士兵符合下列条件之一的，由市、县、区人民政府安排工作：", .trigger, "士官服现役满十二年的", "服现役期间平时荣获二等功以上奖励或者战时荣获三等功以上奖励的", ["因战致残被评定为五级至八级残疾等级的",
   "是烈士子女的"]⟩
theorem rule_1733519e77a0_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1733519e77a0_32 s xs = hit check_1733519e77a0_32.mode ↔
      s = .yes ∧ xs.length = count check_1733519e77a0_32 ∧ witness check_1733519e77a0_32.mode ∈ xs :=
  hit_iff check_1733519e77a0_32 s xs
example : tests check_1733519e77a0_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第十六条（节选）　机动车排放检验机构应当依法开展检验业务，并遵守下列规定：（一）按照国家规定的环保检验方法、技术规范进行检验，出具真实、准确的检验报告；（二）按照规定申请对检验设备的定期检定、校准，定期开展内部检测线的比对，参加生态环境行政主管部门组织的比对试验；（三）实时向市生态环境行政主管部门传送机动车环保检验数据和信息；（四）建立机动车环保检验档案，并按照规定保存环保检验信息和有关技术资料；（五）法律、法规、规章和技术规范规定的其他事项。
逐项履行和适用性核对
-/
def check_f7d4b1485ddf_16 : Rule :=
  ⟨"机动车排放检验机构应当依法开展检验业务，并遵守下列规定：", .joint, "按照国家规定的环保检验方法、技术规范进行检验，出具真实、准确的检验报告", "按照规定申请对检验设备的定期检定、校准，定期开展内部检测线的比对，参加生态环境行政主管部门组织的比对试验", ["实时向市生态环境行政主管部门传送机动车环保检验数据和信息",
   "建立机动车环保检验档案，并按照规定保存环保检验信息和有关技术资料",
   "法律、法规、规章和技术规范规定的其他事项"]⟩
theorem rule_f7d4b1485ddf_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f7d4b1485ddf_16 s xs = hit check_f7d4b1485ddf_16.mode ↔
      s = .yes ∧ xs.length = count check_f7d4b1485ddf_16 ∧ witness check_f7d4b1485ddf_16.mode ∈ xs :=
  hit_iff check_f7d4b1485ddf_16 s xs
example : tests check_f7d4b1485ddf_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
