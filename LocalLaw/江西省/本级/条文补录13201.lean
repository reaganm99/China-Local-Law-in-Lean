import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第三十三条（节选）　违反本条例第二十六条规定的，依照《中华人民共和国广告法》的规定处理。
完整前件与适用依据分支
-/
def check_4fa737f7272e_33 : Rule :=
  ⟨"违反本条例第二十六条规定的", "依照《中华人民共和国广告法》的规定处理", .referral⟩
theorem rule_4fa737f7272e_33 (e : Evidence) :
    applyRule check_4fa737f7272e_33 e = result check_4fa737f7272e_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fa737f7272e_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fa737f7272e_33.response = .yes :=
  triggered_iff check_4fa737f7272e_33 e
example : tests check_4fa737f7272e_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第四十四条（节选）　违反本条例有关规定，《中华人民共和国农业法》《中华人民共和国农业机械化促进法》《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》等有关法律、法规已有法律责任规定的，从其规定。
完整前件与适用依据分支
-/
def check_da1a1e9ed21e_44 : Rule :=
  ⟨"违反本条例有关规定，《中华人民共和国农业法》《中华人民共和国农业机械化促进法》《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》等有关法律、法规已有法律责任规定的", "从其规定", .referral⟩
theorem rule_da1a1e9ed21e_44 (e : Evidence) :
    applyRule check_da1a1e9ed21e_44 e = result check_da1a1e9ed21e_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da1a1e9ed21e_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da1a1e9ed21e_44.response = .yes :=
  triggered_iff check_da1a1e9ed21e_44 e
example : tests check_da1a1e9ed21e_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第四十一条（节选）　对农民专业合作社整车运输的鲜活农产品，符合国家和本省有关规定的，依照规定免收通行费。
完整前件与适用依据分支
-/
def check_b3e0c991adfe_41 : Rule :=
  ⟨"对农民专业合作社整车运输的鲜活农产品，符合国家和本省有关规定的", "依照规定免收通行费", .referral⟩
theorem rule_b3e0c991adfe_41 (e : Evidence) :
    applyRule check_b3e0c991adfe_41 e = result check_b3e0c991adfe_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b3e0c991adfe_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b3e0c991adfe_41.response = .yes :=
  triggered_iff check_b3e0c991adfe_41 e
example : tests check_b3e0c991adfe_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第三十五条（节选）　通过书友会、读书俱乐部或者其他类似组织的形式以及连锁经营的方式，从事出版物发行活动的，适用本章规定。
完整前件与适用依据分支
-/
def check_246ea1019564_35 : Rule :=
  ⟨"通过书友会、读书俱乐部或者其他类似组织的形式以及连锁经营的方式，从事出版物发行活动的", "适用本章规定", .referral⟩
theorem rule_246ea1019564_35 (e : Evidence) :
    applyRule check_246ea1019564_35 e = result check_246ea1019564_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_246ea1019564_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_246ea1019564_35.response = .yes :=
  triggered_iff check_246ea1019564_35 e
example : tests check_246ea1019564_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第十九条（节选）　人力资源和社会保障主管部门没有法律、法规、规章依据或者超越职权对用人单位或者职业介绍机构进行检查的，用人单位或者职业介绍机构有权拒绝。
完整前件与行权分支
-/
def check_03cd4416a7de_19 : Rule :=
  ⟨"人力资源和社会保障主管部门没有法律、法规、规章依据或者超越职权对用人单位或者职业介绍机构进行检查的", "用人单位或者职业介绍机构有权拒绝", .right⟩
theorem rule_03cd4416a7de_19 (e : Evidence) :
    applyRule check_03cd4416a7de_19 e = result check_03cd4416a7de_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_03cd4416a7de_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_03cd4416a7de_19.response = .yes :=
  triggered_iff check_03cd4416a7de_19 e
example : tests check_03cd4416a7de_19 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第五十四条（节选）　监察调查、行政复议、调解、仲裁、行政执法以及对供办案机关认定事实或者涉及诉前活动的个人、组织委托等涉及本条例第四条规定的鉴定事项需要委托鉴定机构进行鉴定的，参照本条例规定的司法鉴定程序执行。
完整前件与适用依据分支
-/
def check_f31bf9506cb9_54 : Rule :=
  ⟨"监察调查、行政复议、调解、仲裁、行政执法以及对供办案机关认定事实或者涉及诉前活动的个人、组织委托等涉及本条例第四条规定的鉴定事项需要委托鉴定机构进行鉴定的", "参照本条例规定的司法鉴定程序执行", .referral⟩
theorem rule_f31bf9506cb9_54 (e : Evidence) :
    applyRule check_f31bf9506cb9_54 e = result check_f31bf9506cb9_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f31bf9506cb9_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f31bf9506cb9_54.response = .yes :=
  triggered_iff check_f31bf9506cb9_54 e
example : tests check_f31bf9506cb9_54 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第五十一条（节选）　防洪法律、法规对洪水引发的崩塌、滑坡、泥石流的防治有规定的，从其规定。
完整前件与适用依据分支
-/
def check_7ae6630cecfb_51 : Rule :=
  ⟨"防洪法律、法规对洪水引发的崩塌、滑坡、泥石流的防治有规定的", "从其规定", .referral⟩
theorem rule_7ae6630cecfb_51 (e : Evidence) :
    applyRule check_7ae6630cecfb_51 e = result check_7ae6630cecfb_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7ae6630cecfb_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7ae6630cecfb_51.response = .yes :=
  triggered_iff check_7ae6630cecfb_51 e
example : tests check_7ae6630cecfb_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第三十六条（节选）　对机动车排气污染防治，本条例未作规定的，依照《江西省机动车排气污染防治条例》执行。
完整前件与适用依据分支
-/
def check_22c0a992b1de_36 : Rule :=
  ⟨"对机动车排气污染防治，本条例未作规定的", "依照《江西省机动车排气污染防治条例》执行", .referral⟩
theorem rule_22c0a992b1de_36 (e : Evidence) :
    applyRule check_22c0a992b1de_36 e = result check_22c0a992b1de_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22c0a992b1de_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22c0a992b1de_36.response = .yes :=
  triggered_iff check_22c0a992b1de_36 e
example : tests check_22c0a992b1de_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第三十二条（节选）　对不履行农业技术承包合同的，按《中华人民共和国合同法》及有关法律、法规办理。
完整前件与适用依据分支
-/
def check_87477599c5d5_32 : Rule :=
  ⟨"对不履行农业技术承包合同的", "按《中华人民共和国合同法》及有关法律、法规办理", .referral⟩
theorem rule_87477599c5d5_32 (e : Evidence) :
    applyRule check_87477599c5d5_32 e = result check_87477599c5d5_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87477599c5d5_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87477599c5d5_32.response = .yes :=
  triggered_iff check_87477599c5d5_32 e
example : tests check_87477599c5d5_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第三十六条（节选）　财政经济工作监督有关报告的听取、审议和审议意见的整理交办、研究处理以及作出决议、跟踪监督等的程序，本章未作具体规定的，按照本办法第十八条至第二十四条的有关规定执行。
完整前件与适用依据分支
-/
def check_269aa5382a83_36 : Rule :=
  ⟨"财政经济工作监督有关报告的听取、审议和审议意见的整理交办、研究处理以及作出决议、跟踪监督等的程序，本章未作具体规定的", "按照本办法第十八条至第二十四条的有关规定执行", .referral⟩
theorem rule_269aa5382a83_36 (e : Evidence) :
    applyRule check_269aa5382a83_36 e = result check_269aa5382a83_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_269aa5382a83_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_269aa5382a83_36.response = .yes :=
  triggered_iff check_269aa5382a83_36 e
example : tests check_269aa5382a83_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第四十二条（节选）　农村村民出卖、出租、赠与住宅后，再申请宅基地的，不予批准。
完整前件与排除分支
-/
def check_a99591739121_42 : Rule :=
  ⟨"农村村民出卖、出租、赠与住宅后，再申请宅基地的", "不予批准", .exclusion⟩
theorem rule_a99591739121_42 (e : Evidence) :
    applyRule check_a99591739121_42 e = result check_a99591739121_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a99591739121_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a99591739121_42.response = .yes :=
  triggered_iff check_a99591739121_42 e
example : tests check_a99591739121_42 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第五十条（节选）　县级以上人民政府农业农村主管部门对违反农村宅基地管理法律、法规的行为进行监督检查的，适用《土地管理法》关于自然资源主管部门监督检查的规定。
完整前件与适用依据分支
-/
def check_a99591739121_50 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门对违反农村宅基地管理法律、法规的行为进行监督检查的", "适用《土地管理法》关于自然资源主管部门监督检查的规定", .referral⟩
theorem rule_a99591739121_50 (e : Evidence) :
    applyRule check_a99591739121_50 e = result check_a99591739121_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a99591739121_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a99591739121_50.response = .yes :=
  triggered_iff check_a99591739121_50 e
example : tests check_a99591739121_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第四十六条（节选）　旅游者、旅游经营者、旅游从业人员、旅游行业组织等发现网络信息搜索结果含有虚假信息的，有权要求旅游搜索引擎提供者采取更正、删除、屏蔽或者断开虚假信息链接等必要措施，或者向文化和旅游主管部门和其他有关部门举报。
完整前件与行权分支
-/
def check_eaf6eb99cbef_46 : Rule :=
  ⟨"旅游者、旅游经营者、旅游从业人员、旅游行业组织等发现网络信息搜索结果含有虚假信息的", "有权要求旅游搜索引擎提供者采取更正、删除、屏蔽或者断开虚假信息链接等必要措施，或者向文化和旅游主管部门和其他有关部门举报", .right⟩
theorem rule_eaf6eb99cbef_46 (e : Evidence) :
    applyRule check_eaf6eb99cbef_46 e = result check_eaf6eb99cbef_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eaf6eb99cbef_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eaf6eb99cbef_46.response = .yes :=
  triggered_iff check_eaf6eb99cbef_46 e
example : tests check_eaf6eb99cbef_46 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第二条（节选）　城市规划区内村镇规划的制定和实施，《中华人民共和国城乡规划法》和《江西省城乡规划条例》另有规定的，依照其规定。
完整前件与适用依据分支
-/
def check_c1bc5351dba3_2 : Rule :=
  ⟨"城市规划区内村镇规划的制定和实施，《中华人民共和国城乡规划法》和《江西省城乡规划条例》另有规定的", "依照其规定", .referral⟩
theorem rule_c1bc5351dba3_2 (e : Evidence) :
    applyRule check_c1bc5351dba3_2 e = result check_c1bc5351dba3_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c1bc5351dba3_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c1bc5351dba3_2.response = .yes :=
  triggered_iff check_c1bc5351dba3_2 e
example : tests check_c1bc5351dba3_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第三十九条（节选）　市场监督管理部门及其执法人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位、上级主管部门或者监察机关对其主要负责人和直接责任人员给予处分。
完整前件与指定办理分支
-/
def check_43fb2cfbb66b_39 : Rule :=
  ⟨"市场监督管理部门及其执法人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位、上级主管部门或者监察机关对其主要负责人和直接责任人员给予处分", .assignment⟩
theorem rule_43fb2cfbb66b_39 (e : Evidence) :
    applyRule check_43fb2cfbb66b_39 e = result check_43fb2cfbb66b_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43fb2cfbb66b_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43fb2cfbb66b_39.response = .yes :=
  triggered_iff check_43fb2cfbb66b_39 e
example : tests check_43fb2cfbb66b_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律法规的有关规定。
完整前件与适用依据分支
-/
def check_116bace29055_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护法律法规的有关规定", .referral⟩
theorem rule_116bace29055_3 (e : Evidence) :
    applyRule check_116bace29055_3 e = result check_116bace29055_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_116bace29055_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_116bace29055_3.response = .yes :=
  triggered_iff check_116bace29055_3 e
example : tests check_116bace29055_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
