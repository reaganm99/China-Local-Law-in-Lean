import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第五条（节选）　下列事项应当向省人民代表大会常务委员会报告，省人民代表大会常务委员会可以提出意见、建议，必要时可以依法作出决议、决定:（一）贯彻实施法律、法规以及执行全国人民代表大会及其常务委员会和省人民代表大会及其常务委员会决议、决定的重要情况；（二）省国民经济和社会发展计划、总预算的执行情况；（三）实施省国民经济和社会发展五年规划的中期评估;（四）省级预算执行和其他财政收支的审计情况以及审计查出问题整改情况；（五）省级国有资产管理情况;（六）省土地利用总体规划、自然资源开发利用总体规划、环境保护规划、城市总体规划等重要规划的编制、修改和实施情况；（七）全省经济建设、改革创新、对外开放、区域发展、环境保护、历史文化保护以及教育、文化、卫生、体育、社会保障等方面的重要情况；（八）有关机关、组织办理省人民代表大会代表建议、批评和意见的情况以及结果；（九）宪法、法律、法规规定应当向省人民代表大会常务委员会报告或者省人民代表大会常务委员会要求报告的其他事项。
列举事项的分项归属
-/
def check_015d39ae1895_5 : Rule :=
  ⟨"下列事项应当向省人民代表大会常务委员会报告，省人民代表大会常务委员会可以提出意见、建议，必要时可以依法作出决议、决定:", .candidate, ["贯彻实施法律、法规以及执行全国人民代表大会及其常务委员会和省人民代表大会及其常务委员会决议、决定的重要情况", "省国民经济和社会发展计划、总预算的执行情况", "实施省国民经济和社会发展五年规划的中期评估", "省级预算执行和其他财政收支的审计情况以及审计查出问题整改情况", "省级国有资产管理情况", "省土地利用总体规划、自然资源开发利用总体规划、环境保护规划、城市总体规划等重要规划的编制、修改和实施情况", "全省经济建设、改革创新、对外开放、区域发展、环境保护、历史文化保护以及教育、文化、卫生、体育、社会保障等方面的重要情况", "有关机关、组织办理省人民代表大会代表建议、批评和意见的情况以及结果", "宪法、法律、法规规定应当向省人民代表大会常务委员会报告或者省人民代表大会常务委员会要求报告的其他事项"]⟩
theorem rule_015d39ae1895_5 (e : Evidence) :
    confirmed check_015d39ae1895_5 e = true ↔ e.sameCase = true ∧ e.common check_015d39ae1895_5.head = .yes ∧
      (∃ s ∈ check_015d39ae1895_5.items, matched check_015d39ae1895_5 e s = true) ∧
      (requiresAll check_015d39ae1895_5.mode = true → ∀ s ∈ check_015d39ae1895_5.items, accounted check_015d39ae1895_5 e s = true) :=
  confirmed_iff check_015d39ae1895_5 e
set_option maxRecDepth 4096 in
example : tests check_015d39ae1895_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第八条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，作下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）会议的其他准备事项。
列举事项的分项归属
-/
def check_54d1c01650ec_8 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，作下列准备工作：", .candidate, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_54d1c01650ec_8 (e : Evidence) :
    confirmed check_54d1c01650ec_8 e = true ↔ e.sameCase = true ∧ e.common check_54d1c01650ec_8.head = .yes ∧
      (∃ s ∈ check_54d1c01650ec_8.items, matched check_54d1c01650ec_8 e s = true) ∧
      (requiresAll check_54d1c01650ec_8.mode = true → ∀ s ∈ check_54d1c01650ec_8.items, accounted check_54d1c01650ec_8 e s = true) :=
  confirmed_iff check_54d1c01650ec_8 e
set_option maxRecDepth 4096 in
example : tests check_54d1c01650ec_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第十一条（节选）　乡(镇)农业技术推广综合服务站的主要职责是：(一)负责组织农业技术的示范推广；(二)负责村农业技术服务组(队)、村农业专业研究组织的业务指导，采取多种形式培训农民技术员、科技示范户；(三)负责农业生产的技术指导；(四)兴办服务实体，开展农业社会化服务。
职责清单中适用项目的记录
-/
def check_207bebde888f_11 : Rule :=
  ⟨"乡(镇)农业技术推广综合服务站的主要职责是：", .role, ["负责组织农业技术的示范推广", "负责村农业技术服务组(队)、村农业专业研究组织的业务指导，采取多种形式培训农民技术员、科技示范户", "负责农业生产的技术指导", "兴办服务实体，开展农业社会化服务"]⟩
theorem rule_207bebde888f_11 (e : Evidence) :
    confirmed check_207bebde888f_11 e = true ↔ e.sameCase = true ∧ e.common check_207bebde888f_11.head = .yes ∧
      (∃ s ∈ check_207bebde888f_11.items, matched check_207bebde888f_11 e s = true) ∧
      (requiresAll check_207bebde888f_11.mode = true → ∀ s ∈ check_207bebde888f_11.items, accounted check_207bebde888f_11 e s = true) :=
  confirmed_iff check_207bebde888f_11 e
set_option maxRecDepth 4096 in
example : tests check_207bebde888f_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第三十五条（节选）　农村公路发展资金主要包括：（一）各级人民政府安排的财政资金；（二）村民委员会通过“一事一议”等方式筹集的资金；（三）企业投资和社会各界捐助；（四）利用农村公路冠名权和路域资源开发经营权等市场化方式筹集的资金；（五）通过其他方式筹集的资金。
列举事项的分项归属
-/
def check_c8ff79c0c7bf_35 : Rule :=
  ⟨"农村公路发展资金主要包括：", .candidate, ["各级人民政府安排的财政资金", "村民委员会通过“一事一议”等方式筹集的资金", "企业投资和社会各界捐助", "利用农村公路冠名权和路域资源开发经营权等市场化方式筹集的资金", "通过其他方式筹集的资金"]⟩
theorem rule_c8ff79c0c7bf_35 (e : Evidence) :
    confirmed check_c8ff79c0c7bf_35 e = true ↔ e.sameCase = true ∧ e.common check_c8ff79c0c7bf_35.head = .yes ∧
      (∃ s ∈ check_c8ff79c0c7bf_35.items, matched check_c8ff79c0c7bf_35 e s = true) ∧
      (requiresAll check_c8ff79c0c7bf_35.mode = true → ∀ s ∈ check_c8ff79c0c7bf_35.items, accounted check_c8ff79c0c7bf_35 e s = true) :=
  confirmed_iff check_c8ff79c0c7bf_35 e
set_option maxRecDepth 4096 in
example : tests check_c8ff79c0c7bf_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第十条（节选）　经营管理部门在审计过程中有下列职权：（一）有权要求被审计单位提供财务收支计划、财务收支执行情况、财务报告及有关材料；（二）有权检查被审计单位的会计凭证、会计帐簿、会计报表等有关文件资料和资产；（三）有权就审计事项的有关问题向有关单位的人员进行调查，被调查的单位和人员应当如实提供有关资料及证明材料；（四）对损害集体经济利益、违反财经法纪的行为，有权制止；（五）审计结果可以向有关部门通报或者向社会公布。
列举事项的分项归属
-/
def check_7333a7e5c99c_10 : Rule :=
  ⟨"经营管理部门在审计过程中有下列职权：", .candidate, ["有权要求被审计单位提供财务收支计划、财务收支执行情况、财务报告及有关材料", "有权检查被审计单位的会计凭证、会计帐簿、会计报表等有关文件资料和资产", "有权就审计事项的有关问题向有关单位的人员进行调查，被调查的单位和人员应当如实提供有关资料及证明材料", "对损害集体经济利益、违反财经法纪的行为，有权制止", "审计结果可以向有关部门通报或者向社会公布"]⟩
theorem rule_7333a7e5c99c_10 (e : Evidence) :
    confirmed check_7333a7e5c99c_10 e = true ↔ e.sameCase = true ∧ e.common check_7333a7e5c99c_10.head = .yes ∧
      (∃ s ∈ check_7333a7e5c99c_10.items, matched check_7333a7e5c99c_10 e s = true) ∧
      (requiresAll check_7333a7e5c99c_10.mode = true → ∀ s ∈ check_7333a7e5c99c_10.items, accounted check_7333a7e5c99c_10 e s = true) :=
  confirmed_iff check_7333a7e5c99c_10 e
set_option maxRecDepth 4096 in
example : tests check_7333a7e5c99c_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第八条（节选）　产品质量监督检查以下列产品为重点：（一）可能危及人体健康和人身、财产安全的产品；（二）影响国计民生的重要产品；（三）消费者和有关组织反映有质量问题的产品；（四）法律、法规规定应当重点检查的产品。
列举事项的分项归属
-/
def check_cc2341f87d88_8 : Rule :=
  ⟨"产品质量监督检查以下列产品为重点：", .candidate, ["可能危及人体健康和人身、财产安全的产品", "影响国计民生的重要产品", "消费者和有关组织反映有质量问题的产品", "法律、法规规定应当重点检查的产品"]⟩
theorem rule_cc2341f87d88_8 (e : Evidence) :
    confirmed check_cc2341f87d88_8 e = true ↔ e.sameCase = true ∧ e.common check_cc2341f87d88_8.head = .yes ∧
      (∃ s ∈ check_cc2341f87d88_8.items, matched check_cc2341f87d88_8 e s = true) ∧
      (requiresAll check_cc2341f87d88_8.mode = true → ∀ s ∈ check_cc2341f87d88_8.items, accounted check_cc2341f87d88_8 e s = true) :=
  confirmed_iff check_cc2341f87d88_8 e
set_option maxRecDepth 4096 in
example : tests check_cc2341f87d88_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第三十四条（节选）　下列用海，经省财政部门和海洋行政主管部门审查批准，可以减缴或者免缴海域使用金：（一）公用设施用海；（二）国家和省重大建设项目用海；（三）增殖、养殖用海。
列举事项的分项归属
-/
def check_26f07fd0c6c7_34 : Rule :=
  ⟨"下列用海，经省财政部门和海洋行政主管部门审查批准，可以减缴或者免缴海域使用金：", .candidate, ["公用设施用海", "国家和省重大建设项目用海", "增殖、养殖用海"]⟩
theorem rule_26f07fd0c6c7_34 (e : Evidence) :
    confirmed check_26f07fd0c6c7_34 e = true ↔ e.sameCase = true ∧ e.common check_26f07fd0c6c7_34.head = .yes ∧
      (∃ s ∈ check_26f07fd0c6c7_34.items, matched check_26f07fd0c6c7_34 e s = true) ∧
      (requiresAll check_26f07fd0c6c7_34.mode = true → ∀ s ∈ check_26f07fd0c6c7_34.items, accounted check_26f07fd0c6c7_34 e s = true) :=
  confirmed_iff check_26f07fd0c6c7_34 e
set_option maxRecDepth 4096 in
example : tests check_26f07fd0c6c7_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第十三条（节选）　下列计量器具不得销售：（一）无产品合格证明的；（二）伪造、冒用厂名、厂址的；（三）以假充真、以次充好、使用残次零配件制造的；（四）国家明令禁止销售的。
列举禁令的行为命中
-/
def check_aa7b921a7565_13 : Rule :=
  ⟨"下列计量器具不得销售：", .prohibited, ["无产品合格证明的", "伪造、冒用厂名、厂址的", "以假充真、以次充好、使用残次零配件制造的", "国家明令禁止销售的"]⟩
theorem rule_aa7b921a7565_13 (e : Evidence) :
    confirmed check_aa7b921a7565_13 e = true ↔ e.sameCase = true ∧ e.common check_aa7b921a7565_13.head = .yes ∧
      (∃ s ∈ check_aa7b921a7565_13.items, matched check_aa7b921a7565_13 e s = true) ∧
      (requiresAll check_aa7b921a7565_13.mode = true → ∀ s ∈ check_aa7b921a7565_13.items, accounted check_aa7b921a7565_13 e s = true) :=
  confirmed_iff check_aa7b921a7565_13 e
set_option maxRecDepth 4096 in
example : tests check_aa7b921a7565_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第三十八条（节选）　生态保护补偿资金的来源包括：（一）国家、省、市财政拨付的生态保护补偿资金；（二）旅游门票收入中的生态保护补偿部分；（三）渔业资源增殖保护费中的生态保护补偿部分；（四）资源使用费中的生态保护补偿部分；（五）社会捐赠的资金；（六）通过其他方式筹集的资金。
列举事项的分项归属
-/
def check_14f0b1457cd0_38 : Rule :=
  ⟨"生态保护补偿资金的来源包括：", .candidate, ["国家、省、市财政拨付的生态保护补偿资金", "旅游门票收入中的生态保护补偿部分", "渔业资源增殖保护费中的生态保护补偿部分", "资源使用费中的生态保护补偿部分", "社会捐赠的资金", "通过其他方式筹集的资金"]⟩
theorem rule_14f0b1457cd0_38 (e : Evidence) :
    confirmed check_14f0b1457cd0_38 e = true ↔ e.sameCase = true ∧ e.common check_14f0b1457cd0_38.head = .yes ∧
      (∃ s ∈ check_14f0b1457cd0_38.items, matched check_14f0b1457cd0_38 e s = true) ∧
      (requiresAll check_14f0b1457cd0_38.mode = true → ∀ s ∈ check_14f0b1457cd0_38.items, accounted check_14f0b1457cd0_38 e s = true) :=
  confirmed_iff check_14f0b1457cd0_38 e
set_option maxRecDepth 4096 in
example : tests check_14f0b1457cd0_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
