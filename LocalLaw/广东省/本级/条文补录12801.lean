import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第十三条（节选）　下列事项，由农村集体经济组织成员大会决定：（一）制定、修改农村集体经济组织章程；（二）土地承包方案、集体资产产权量化折股及股权配置方案；（三）集体土地征收征用补偿费等费用的分配方案；（四）农村集体经济组织的合并、分立、解散；（五）重大的集体资产产权变更；（六）较大数额的举债或者担保；（七）其他应当由成员大会决定的事项。
列举事项的分项归属
-/
def check_4726bd58a5b3_13 : Rule :=
  ⟨"下列事项，由农村集体经济组织成员大会决定：", .candidate, ["制定、修改农村集体经济组织章程", "土地承包方案、集体资产产权量化折股及股权配置方案", "集体土地征收征用补偿费等费用的分配方案", "农村集体经济组织的合并、分立、解散", "重大的集体资产产权变更", "较大数额的举债或者担保", "其他应当由成员大会决定的事项"]⟩
theorem rule_4726bd58a5b3_13 (e : Evidence) :
    confirmed check_4726bd58a5b3_13 e = true ↔ e.sameCase = true ∧ e.common check_4726bd58a5b3_13.head = .yes ∧
      (∃ s ∈ check_4726bd58a5b3_13.items, matched check_4726bd58a5b3_13 e s = true) ∧
      (requiresAll check_4726bd58a5b3_13.mode = true → ∀ s ∈ check_4726bd58a5b3_13.items, accounted check_4726bd58a5b3_13 e s = true) :=
  confirmed_iff check_4726bd58a5b3_13 e
set_option maxRecDepth 4096 in
example : tests check_4726bd58a5b3_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第十四条（节选）　下列事项，由农村集体经济组织成员代表会议决定：（一）年度财务收支预决算方案以及计划外较大的财务开支；（二）集体资产经营目标、经营方式和经营方案；（三）建设用地使用权的流转；（四）经济项目投资、公益项目投资；（五）年度集体资产收益分配方案以及预留公益金、公积金；（六）其他重要经营管理事项。
列举事项的分项归属
-/
def check_4726bd58a5b3_14 : Rule :=
  ⟨"下列事项，由农村集体经济组织成员代表会议决定：", .candidate, ["年度财务收支预决算方案以及计划外较大的财务开支", "集体资产经营目标、经营方式和经营方案", "建设用地使用权的流转", "经济项目投资、公益项目投资", "年度集体资产收益分配方案以及预留公益金、公积金", "其他重要经营管理事项"]⟩
theorem rule_4726bd58a5b3_14 (e : Evidence) :
    confirmed check_4726bd58a5b3_14 e = true ↔ e.sameCase = true ∧ e.common check_4726bd58a5b3_14.head = .yes ∧
      (∃ s ∈ check_4726bd58a5b3_14.items, matched check_4726bd58a5b3_14 e s = true) ∧
      (requiresAll check_4726bd58a5b3_14.mode = true → ∀ s ∈ check_4726bd58a5b3_14.items, accounted check_4726bd58a5b3_14 e s = true) :=
  confirmed_iff check_4726bd58a5b3_14 e
set_option maxRecDepth 4096 in
example : tests check_4726bd58a5b3_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第十二条（节选）　任何单位和个人不得为他人经营无合法来源证明进口货物、物品提供下列便利：（一）提供交通运输工具修造、改装、维护、补给、引导、停靠等服务；（二）提供货物、物品装卸、运输、寄递、储存等服务；（三）提供贷款、资金、账号、发票、证明、海关单证等；（四）提供商品标识、包装、说明书、合格证等；（五）法律、法规规定的其他情形。
列举禁令的行为命中
-/
def check_88046a98248f_12 : Rule :=
  ⟨"任何单位和个人不得为他人经营无合法来源证明进口货物、物品提供下列便利：", .prohibited, ["提供交通运输工具修造、改装、维护、补给、引导、停靠等服务", "提供货物、物品装卸、运输、寄递、储存等服务", "提供贷款、资金、账号、发票、证明、海关单证等", "提供商品标识、包装、说明书、合格证等", "法律、法规规定的其他情形"]⟩
theorem rule_88046a98248f_12 (e : Evidence) :
    confirmed check_88046a98248f_12 e = true ↔ e.sameCase = true ∧ e.common check_88046a98248f_12.head = .yes ∧
      (∃ s ∈ check_88046a98248f_12.items, matched check_88046a98248f_12 e s = true) ∧
      (requiresAll check_88046a98248f_12.mode = true → ∀ s ∈ check_88046a98248f_12.items, accounted check_88046a98248f_12 e s = true) :=
  confirmed_iff check_88046a98248f_12 e
set_option maxRecDepth 4096 in
example : tests check_88046a98248f_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第十四条（节选）　任何单位和个人不得逃避海关监管，以牟利为目的实施下列行为：（一）购买、携带、运输、寄递物品入境后倒卖；（二）利用个人免税购物额度购买免税品后倒卖；（三）组织、招揽他人从事本条第一项、第二项行为。
列举禁令的行为命中
-/
def check_88046a98248f_14 : Rule :=
  ⟨"任何单位和个人不得逃避海关监管，以牟利为目的实施下列行为：", .prohibited, ["购买、携带、运输、寄递物品入境后倒卖", "利用个人免税购物额度购买免税品后倒卖", "组织、招揽他人从事本条第一项、第二项行为"]⟩
theorem rule_88046a98248f_14 (e : Evidence) :
    confirmed check_88046a98248f_14 e = true ↔ e.sameCase = true ∧ e.common check_88046a98248f_14.head = .yes ∧
      (∃ s ∈ check_88046a98248f_14.items, matched check_88046a98248f_14 e s = true) ∧
      (requiresAll check_88046a98248f_14.mode = true → ∀ s ∈ check_88046a98248f_14.items, accounted check_88046a98248f_14 e s = true) :=
  confirmed_iff check_88046a98248f_14 e
set_option maxRecDepth 4096 in
example : tests check_88046a98248f_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第九条（节选）　当事人申请调处土地权属纠纷，应根据不同情况提交下列相应的有关证据材料：（一）县级以上人民政府核发的不动产权属证明材料；（二）县级以上人民政府及其主管部门依法批准征收、划拨土地的文件、附图和有关的补偿协议书、补偿清单；依法出让土地使用权的出让合同书和交付地价款的凭证；规划部门批准规划用地的文件及红线图；（三）乡（镇）人民政府依法批准农民建房用地的文件；（四）土地资源详查工作中，按规定形成的土地权属界线核定书及附图；（五）生效的人民政府的调解书、行政裁决和人民法院的裁定书、判决书以及有关土地权属协议书；（六）法律规定可以作为证据的有关文件、资料。
列举事项的分项归属
-/
def check_b7e614c390f1_9 : Rule :=
  ⟨"当事人申请调处土地权属纠纷，应根据不同情况提交下列相应的有关证据材料：", .candidate, ["县级以上人民政府核发的不动产权属证明材料", "县级以上人民政府及其主管部门依法批准征收、划拨土地的文件、附图和有关的补偿协议书、补偿清单；依法出让土地使用权的出让合同书和交付地价款的凭证；规划部门批准规划用地的文件及红线图", "乡（镇）人民政府依法批准农民建房用地的文件", "土地资源详查工作中，按规定形成的土地权属界线核定书及附图", "生效的人民政府的调解书、行政裁决和人民法院的裁定书、判决书以及有关土地权属协议书", "法律规定可以作为证据的有关文件、资料"]⟩
theorem rule_b7e614c390f1_9 (e : Evidence) :
    confirmed check_b7e614c390f1_9 e = true ↔ e.sameCase = true ∧ e.common check_b7e614c390f1_9.head = .yes ∧
      (∃ s ∈ check_b7e614c390f1_9.items, matched check_b7e614c390f1_9 e s = true) ∧
      (requiresAll check_b7e614c390f1_9.mode = true → ∀ s ∈ check_b7e614c390f1_9.items, accounted check_b7e614c390f1_9 e s = true) :=
  confirmed_iff check_b7e614c390f1_9 e
set_option maxRecDepth 4096 in
example : tests check_b7e614c390f1_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第十三条（节选）　行业组织不得利用其优势地位和条件，从事下列价格违法行为，损害消费者、经营者的合法价格权益和社会公共利益：（一）组织本行业的经营者相互串通，操纵市场价格；（二）捏造、散布涨价信息以及利用其他手段哄抬价格，推动商品价格过高上涨。
列举禁令的行为命中
-/
def check_a286ee24b324_13 : Rule :=
  ⟨"行业组织不得利用其优势地位和条件，从事下列价格违法行为，损害消费者、经营者的合法价格权益和社会公共利益：", .prohibited, ["组织本行业的经营者相互串通，操纵市场价格", "捏造、散布涨价信息以及利用其他手段哄抬价格，推动商品价格过高上涨"]⟩
theorem rule_a286ee24b324_13 (e : Evidence) :
    confirmed check_a286ee24b324_13 e = true ↔ e.sameCase = true ∧ e.common check_a286ee24b324_13.head = .yes ∧
      (∃ s ∈ check_a286ee24b324_13.items, matched check_a286ee24b324_13 e s = true) ∧
      (requiresAll check_a286ee24b324_13.mode = true → ∀ s ∈ check_a286ee24b324_13.items, accounted check_a286ee24b324_13 e s = true) :=
  confirmed_iff check_a286ee24b324_13 e
set_option maxRecDepth 4096 in
example : tests check_a286ee24b324_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第十四条（节选）　下列商品价格和服务价格，政府在必要时可以实行政府指导价或者政府定价：（一）与国民经济、社会发展和人民生活关系重大的极少数商品价格；（二）资源稀缺的少数商品价格；（三）自然垄断经营及其他带有保护、垄断性质的商品和服务价格；（四）重要的公用事业价格和公益性服务价格。
列举事项的分项归属
-/
def check_a286ee24b324_14 : Rule :=
  ⟨"下列商品价格和服务价格，政府在必要时可以实行政府指导价或者政府定价：", .candidate, ["与国民经济、社会发展和人民生活关系重大的极少数商品价格", "资源稀缺的少数商品价格", "自然垄断经营及其他带有保护、垄断性质的商品和服务价格", "重要的公用事业价格和公益性服务价格"]⟩
theorem rule_a286ee24b324_14 (e : Evidence) :
    confirmed check_a286ee24b324_14 e = true ↔ e.sameCase = true ∧ e.common check_a286ee24b324_14.head = .yes ∧
      (∃ s ∈ check_a286ee24b324_14.items, matched check_a286ee24b324_14 e s = true) ∧
      (requiresAll check_a286ee24b324_14.mode = true → ∀ s ∈ check_a286ee24b324_14.items, accounted check_a286ee24b324_14 e s = true) :=
  confirmed_iff check_a286ee24b324_14 e
set_option maxRecDepth 4096 in
example : tests check_a286ee24b324_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第五条（节选）　下列房地产可以依照本条例进行评估：（一）买卖、产权交换的房地产；（二）继承、分割、合并或者赠与的房地产；（三）实行合营、联营、股份经营的房地产；（四）抵押、投入保险的房地产；（五）进行兼并、清算的房地产；（六）当事人认为需要评估的房地产。
列举事项的分项归属
-/
def check_975a2db0da3d_5 : Rule :=
  ⟨"下列房地产可以依照本条例进行评估：", .candidate, ["买卖、产权交换的房地产", "继承、分割、合并或者赠与的房地产", "实行合营、联营、股份经营的房地产", "抵押、投入保险的房地产", "进行兼并、清算的房地产", "当事人认为需要评估的房地产"]⟩
theorem rule_975a2db0da3d_5 (e : Evidence) :
    confirmed check_975a2db0da3d_5 e = true ↔ e.sameCase = true ∧ e.common check_975a2db0da3d_5.head = .yes ∧
      (∃ s ∈ check_975a2db0da3d_5.items, matched check_975a2db0da3d_5 e s = true) ∧
      (requiresAll check_975a2db0da3d_5.mode = true → ∀ s ∈ check_975a2db0da3d_5.items, accounted check_975a2db0da3d_5 e s = true) :=
  confirmed_iff check_975a2db0da3d_5 e
set_option maxRecDepth 4096 in
example : tests check_975a2db0da3d_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第十九条（节选）　村民委员会成员一般具备下列条件：（一）拥护中国共产党的领导；（二）遵守宪法、法律、法规和政策；（三）遵守村民自治章程和村规民约；（四）品行良好，公道正派，热心公益；（五）有一定的组织管理和化解矛盾纠纷的能力，工作认真负责，能够在本村工作并带头促进农村经济社会发展；（六）具有初中以上学历，具备正常履行职责的身体条件，新任的村民委员会成员具有高中以上学历或者相当文化程度。
列举事项的分项归属
-/
def check_d7af62f10d57_19 : Rule :=
  ⟨"村民委员会成员一般具备下列条件：", .candidate, ["拥护中国共产党的领导", "遵守宪法、法律、法规和政策", "遵守村民自治章程和村规民约", "品行良好，公道正派，热心公益", "有一定的组织管理和化解矛盾纠纷的能力，工作认真负责，能够在本村工作并带头促进农村经济社会发展", "具有初中以上学历，具备正常履行职责的身体条件，新任的村民委员会成员具有高中以上学历或者相当文化程度"]⟩
theorem rule_d7af62f10d57_19 (e : Evidence) :
    confirmed check_d7af62f10d57_19 e = true ↔ e.sameCase = true ∧ e.common check_d7af62f10d57_19.head = .yes ∧
      (∃ s ∈ check_d7af62f10d57_19.items, matched check_d7af62f10d57_19 e s = true) ∧
      (requiresAll check_d7af62f10d57_19.mode = true → ∀ s ∈ check_d7af62f10d57_19.items, accounted check_d7af62f10d57_19 e s = true) :=
  confirmed_iff check_d7af62f10d57_19 e
set_option maxRecDepth 4096 in
example : tests check_d7af62f10d57_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第三十七条（节选）　县级以上人民政府水行政主管部门及其监督检查人员履行本条例规定的监督检查职责时，有权采取下列措施：（一）要求被检查对象提供有关文件、证照、资料；（二）要求被检查对象就执行本条例的有关问题作出说明；（三）进入被检查对象的生产场所进行调查；（四）责令被检查对象停止违反本条例的行为，履行法定义务；（五）法律法规规定的其他监督检查措施。
列举事项的分项归属
-/
def check_bdb86caab565_37 : Rule :=
  ⟨"县级以上人民政府水行政主管部门及其监督检查人员履行本条例规定的监督检查职责时，有权采取下列措施：", .candidate, ["要求被检查对象提供有关文件、证照、资料", "要求被检查对象就执行本条例的有关问题作出说明", "进入被检查对象的生产场所进行调查", "责令被检查对象停止违反本条例的行为，履行法定义务", "法律法规规定的其他监督检查措施"]⟩
theorem rule_bdb86caab565_37 (e : Evidence) :
    confirmed check_bdb86caab565_37 e = true ↔ e.sameCase = true ∧ e.common check_bdb86caab565_37.head = .yes ∧
      (∃ s ∈ check_bdb86caab565_37.items, matched check_bdb86caab565_37 e s = true) ∧
      (requiresAll check_bdb86caab565_37.mode = true → ∀ s ∈ check_bdb86caab565_37.items, accounted check_bdb86caab565_37 e s = true) :=
  confirmed_iff check_bdb86caab565_37 e
set_option maxRecDepth 4096 in
example : tests check_bdb86caab565_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第十条（节选）　在开发区投资，可采取以下方式：（一）中外合资经营；（二）中外合作经营；（三）外资独资经营；（四）国内独资经营或联合经营；（五）外国政府贷款，商业贷款；（六）对外加工装配、补偿贸易；（七）租赁或受让开发区企业；（八）购买开发区企业的债券或股票；（九）兴办股份制企业；（十）中华人民共和国法律允许的其他方式。
列举事项的分项归属
-/
def check_9c7d64412b9d_10 : Rule :=
  ⟨"在开发区投资，可采取以下方式：", .candidate, ["中外合资经营", "中外合作经营", "外资独资经营", "国内独资经营或联合经营", "外国政府贷款，商业贷款", "对外加工装配、补偿贸易", "租赁或受让开发区企业", "购买开发区企业的债券或股票", "兴办股份制企业", "中华人民共和国法律允许的其他方式"]⟩
theorem rule_9c7d64412b9d_10 (e : Evidence) :
    confirmed check_9c7d64412b9d_10 e = true ↔ e.sameCase = true ∧ e.common check_9c7d64412b9d_10.head = .yes ∧
      (∃ s ∈ check_9c7d64412b9d_10.items, matched check_9c7d64412b9d_10 e s = true) ∧
      (requiresAll check_9c7d64412b9d_10.mode = true → ∀ s ∈ check_9c7d64412b9d_10.items, accounted check_9c7d64412b9d_10 e s = true) :=
  confirmed_iff check_9c7d64412b9d_10 e
set_option maxRecDepth 4096 in
example : tests check_9c7d64412b9d_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第十四条（节选）　技术引进可采取以下方式：（一）专利、专有技术许可贸易；（二）技术服务；（三）计算机软件许可；（四）合作生产或合作设计；（五）聘请专家任职；（六）购买技术资料等。
列举事项的分项归属
-/
def check_9c7d64412b9d_14 : Rule :=
  ⟨"技术引进可采取以下方式：", .candidate, ["专利、专有技术许可贸易", "技术服务", "计算机软件许可", "合作生产或合作设计", "聘请专家任职", "购买技术资料等"]⟩
theorem rule_9c7d64412b9d_14 (e : Evidence) :
    confirmed check_9c7d64412b9d_14 e = true ↔ e.sameCase = true ∧ e.common check_9c7d64412b9d_14.head = .yes ∧
      (∃ s ∈ check_9c7d64412b9d_14.items, matched check_9c7d64412b9d_14 e s = true) ∧
      (requiresAll check_9c7d64412b9d_14.mode = true → ∀ s ∈ check_9c7d64412b9d_14.items, accounted check_9c7d64412b9d_14 e s = true) :=
  confirmed_iff check_9c7d64412b9d_14 e
set_option maxRecDepth 4096 in
example : tests check_9c7d64412b9d_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第十六条（节选）　开发区的土地开发和各项基础设施、公共设施的兴建，可采取以下方式：（一）国内外投资者成片开发；（二）国内外投资者与开发区合资或合作兴建；（三）开发区与湛江市有关部门共同兴建；（四）符合国家法律规定的其他方式。
列举事项的分项归属
-/
def check_9c7d64412b9d_16 : Rule :=
  ⟨"开发区的土地开发和各项基础设施、公共设施的兴建，可采取以下方式：", .candidate, ["国内外投资者成片开发", "国内外投资者与开发区合资或合作兴建", "开发区与湛江市有关部门共同兴建", "符合国家法律规定的其他方式"]⟩
theorem rule_9c7d64412b9d_16 (e : Evidence) :
    confirmed check_9c7d64412b9d_16 e = true ↔ e.sameCase = true ∧ e.common check_9c7d64412b9d_16.head = .yes ∧
      (∃ s ∈ check_9c7d64412b9d_16.items, matched check_9c7d64412b9d_16 e s = true) ∧
      (requiresAll check_9c7d64412b9d_16.mode = true → ∀ s ∈ check_9c7d64412b9d_16.items, accounted check_9c7d64412b9d_16 e s = true) :=
  confirmed_iff check_9c7d64412b9d_16 e
set_option maxRecDepth 4096 in
example : tests check_9c7d64412b9d_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
