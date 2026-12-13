import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第二十一条（节选）　工会对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查时，有权向有关单位或者知情人调查取证，查阅、复制与侵权事实有关的资料和其他证明材料，并提出意见；
条件或办理时点对应的完整前件与行权分支
-/
def check_77dc3832dd4d_21 : Rule :=
  ⟨"工会对企业、事业单位、社会组织侵犯职工合法权益的问题进行调查时", "有权向有关单位或者知情人调查取证，查阅、复制与侵权事实有关的资料和其他证明材料，并提出意见", .right⟩
theorem rule_77dc3832dd4d_21 (e : Evidence) :
    applyRule check_77dc3832dd4d_21 e = result check_77dc3832dd4d_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_77dc3832dd4d_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_77dc3832dd4d_21.response = .yes :=
  triggered_iff check_77dc3832dd4d_21 e
example : tests check_77dc3832dd4d_21 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第八条（节选）　医疗保健机构按本实施办法规定开展婚前医学检查的，由市（包括州，下同）级卫生行政部门许可；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9d360930a176_8 : Rule :=
  ⟨"医疗保健机构按本实施办法规定开展婚前医学检查的", "由市（包括州，下同）级卫生行政部门许可", .assignment⟩
theorem rule_9d360930a176_8 (e : Evidence) :
    applyRule check_9d360930a176_8 e = result check_9d360930a176_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9d360930a176_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9d360930a176_8.response = .yes :=
  triggered_iff check_9d360930a176_8 e
example : tests check_9d360930a176_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第十三条（节选）　法律、行政法规另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_c96271d04ce1_13 : Rule :=
  ⟨"法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_c96271d04ce1_13 (e : Evidence) :
    applyRule check_c96271d04ce1_13 e = result check_c96271d04ce1_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c96271d04ce1_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c96271d04ce1_13.response = .yes :=
  triggered_iff check_c96271d04ce1_13 e
example : tests check_c96271d04ce1_13 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第七十二条（节选）　在道路两侧及隔离带上种植植物、设置广告牌或者管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距的，由公安机关交通管理部门责令行为人排除妨碍；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_89eb25c392be_72 : Rule :=
  ⟨"在道路两侧及隔离带上种植植物、设置广告牌或者管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距的", "由公安机关交通管理部门责令行为人排除妨碍", .assignment⟩
theorem rule_89eb25c392be_72 (e : Evidence) :
    applyRule check_89eb25c392be_72 e = result check_89eb25c392be_72.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89eb25c392be_72.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89eb25c392be_72.response = .yes :=
  triggered_iff check_89eb25c392be_72 e
example : tests check_89eb25c392be_72 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第五条（节选）　经过两个以上市、州的，由省公安机关主管，或者由省公安机关授权的市、州公安机关主管。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_0e2e798f30d7_5 : Rule :=
  ⟨"经过两个以上市、州的", "由省公安机关主管，或者由省公安机关授权的市、州公安机关主管", .assignment⟩
theorem rule_0e2e798f30d7_5 (e : Evidence) :
    applyRule check_0e2e798f30d7_5 e = result check_0e2e798f30d7_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0e2e798f30d7_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0e2e798f30d7_5.response = .yes :=
  triggered_iff check_0e2e798f30d7_5 e
example : tests check_0e2e798f30d7_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第三十三条（节选）　具有债权内容的调解协议，公证机关依法赋予其强制执行效力的，债务人不履行的，债权人可以向人民法院申请执行。
条件或办理时点对应的完整前件与可选分支
-/
def check_93e482a949c5_33 : Rule :=
  ⟨"具有债权内容的调解协议，公证机关依法赋予其强制执行效力的，债务人不履行的", "债权人可以向人民法院申请执行", .option⟩
theorem rule_93e482a949c5_33 (e : Evidence) :
    applyRule check_93e482a949c5_33 e = result check_93e482a949c5_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_93e482a949c5_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_93e482a949c5_33.response = .yes :=
  triggered_iff check_93e482a949c5_33 e
example : tests check_93e482a949c5_33 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第六十二条（节选）　利用本省财政资金设立的研究开发机构、高等院校实施科技成果转化，已经履行勤勉尽责义务仍发生投资亏损的，经单位主管部门审核后，不纳入研究开发机构、高等院校国有资产投资保值增值考核范围，按有关规定办理亏损资产核销手续。
条件或办理时点对应的完整前件与排除分支
-/
def check_f0cd6d75015f_62 : Rule :=
  ⟨"利用本省财政资金设立的研究开发机构、高等院校实施科技成果转化，已经履行勤勉尽责义务仍发生投资亏损的，经单位主管部门审核后", "不纳入研究开发机构、高等院校国有资产投资保值增值考核范围，按有关规定办理亏损资产核销手续", .exclusion⟩
theorem rule_f0cd6d75015f_62 (e : Evidence) :
    applyRule check_f0cd6d75015f_62 e = result check_f0cd6d75015f_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f0cd6d75015f_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f0cd6d75015f_62.response = .yes :=
  triggered_iff check_f0cd6d75015f_62 e
example : tests check_f0cd6d75015f_62 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第十二条（节选）　无致害人或致害人及其监护人无力承担的，由见义勇为人员所在工作单位暂付；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4596a561c399_12 : Rule :=
  ⟨"无致害人或致害人及其监护人无力承担的", "由见义勇为人员所在工作单位暂付", .assignment⟩
theorem rule_4596a561c399_12 (e : Evidence) :
    applyRule check_4596a561c399_12 e = result check_4596a561c399_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4596a561c399_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4596a561c399_12.response = .yes :=
  triggered_iff check_4596a561c399_12 e
example : tests check_4596a561c399_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第三十九条（节选）　逾期未补建的，由县级以上人民政府城乡规划建设行政主管部门依法查处。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b9927828a38e_39 : Rule :=
  ⟨"逾期未补建的", "由县级以上人民政府城乡规划建设行政主管部门依法查处", .assignment⟩
theorem rule_b9927828a38e_39 (e : Evidence) :
    applyRule check_b9927828a38e_39 e = result check_b9927828a38e_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b9927828a38e_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b9927828a38e_39.response = .yes :=
  triggered_iff check_b9927828a38e_39 e
example : tests check_b9927828a38e_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第三十三条（节选）　审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的，依照本条例有关规定启动审查程序。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_7247cfc6f78e_33 : Rule :=
  ⟨"审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的", "依照本条例有关规定启动审查程序", .referral⟩
theorem rule_7247cfc6f78e_33 (e : Evidence) :
    applyRule check_7247cfc6f78e_33 e = result check_7247cfc6f78e_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7247cfc6f78e_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7247cfc6f78e_33.response = .yes :=
  triggered_iff check_7247cfc6f78e_33 e
example : tests check_7247cfc6f78e_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第三十条（节选）　违反本条例规定，拒绝地质矿产行政主管部门行使检查权，或在被检查时弄虚作假，拒报或谎报地质环境勘查、监测和评价资料的，未按时提交或拒不提交矿产资源开发利用情况年度报告的，由县级以上地质矿产行政主管部门责令限期改正；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_875e9e82cd67_30 : Rule :=
  ⟨"违反本条例规定，拒绝地质矿产行政主管部门行使检查权，或在被检查时弄虚作假，拒报或谎报地质环境勘查、监测和评价资料的，未按时提交或拒不提交矿产资源开发利用情况年度报告的", "由县级以上地质矿产行政主管部门责令限期改正", .assignment⟩
theorem rule_875e9e82cd67_30 (e : Evidence) :
    applyRule check_875e9e82cd67_30 e = result check_875e9e82cd67_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_875e9e82cd67_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_875e9e82cd67_30.response = .yes :=
  triggered_iff check_875e9e82cd67_30 e
example : tests check_875e9e82cd67_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第七十二条（节选）　尚不构成犯罪的，由有关部门依法给予行政处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_41b71eea06fb_72 : Rule :=
  ⟨"尚不构成犯罪的", "由有关部门依法给予行政处罚", .assignment⟩
theorem rule_41b71eea06fb_72 (e : Evidence) :
    applyRule check_41b71eea06fb_72 e = result check_41b71eea06fb_72.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_41b71eea06fb_72.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_41b71eea06fb_72.response = .yes :=
  triggered_iff check_41b71eea06fb_72 e
example : tests check_41b71eea06fb_72 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第三十三条（节选）　符合《四川省保护和奖励见义勇为条例》规定的，按照该规定处理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_1daca8618902_33 : Rule :=
  ⟨"符合《四川省保护和奖励见义勇为条例》规定的", "按照该规定处理", .referral⟩
theorem rule_1daca8618902_33 (e : Evidence) :
    applyRule check_1daca8618902_33 e = result check_1daca8618902_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1daca8618902_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1daca8618902_33.response = .yes :=
  triggered_iff check_1daca8618902_33 e
example : tests check_1daca8618902_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第十八条（节选）　村民外出，村民选举委员会无法与本人取得联系或者联系后本人在选举日不能回村参加选举，且没有书面委托他人代为投票的，可以不计算在登记参加选举的村民总数内。
条件或办理时点对应的完整前件与可选分支
-/
def check_68b2532774be_18 : Rule :=
  ⟨"村民外出，村民选举委员会无法与本人取得联系或者联系后本人在选举日不能回村参加选举，且没有书面委托他人代为投票的", "可以不计算在登记参加选举的村民总数内", .option⟩
theorem rule_68b2532774be_18 (e : Evidence) :
    applyRule check_68b2532774be_18 e = result check_68b2532774be_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_68b2532774be_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_68b2532774be_18.response = .yes :=
  triggered_iff check_68b2532774be_18 e
example : tests check_68b2532774be_18 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第三十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e3255757ff90_39 : Rule :=
  ⟨"构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_e3255757ff90_39 (e : Evidence) :
    applyRule check_e3255757ff90_39 e = result check_e3255757ff90_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e3255757ff90_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e3255757ff90_39.response = .yes :=
  triggered_iff check_e3255757ff90_39 e
example : tests check_e3255757ff90_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第六十七条（节选）　逾期不捕回的，由有关部门代为捕回或者采取降低负面影响的措施，所需费用由违法者承担；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1c156a77d699_67 : Rule :=
  ⟨"逾期不捕回的", "由有关部门代为捕回或者采取降低负面影响的措施，所需费用由违法者承担", .assignment⟩
theorem rule_1c156a77d699_67 (e : Evidence) :
    applyRule check_1c156a77d699_67 e = result check_1c156a77d699_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c156a77d699_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c156a77d699_67.response = .yes :=
  triggered_iff check_1c156a77d699_67 e
example : tests check_1c156a77d699_67 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第四十四条（节选）　违反本条例第十四条，公路、铁路、水路、航空等交通运输经营单位以及邮政、快递、物流等经营单位未在经营场所人员密集区的显著位置设立禁毒警示标识、公布举报方式的，由公安机关责令改正，给予警告。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7458e3c7f8a3_44 : Rule :=
  ⟨"违反本条例第十四条，公路、铁路、水路、航空等交通运输经营单位以及邮政、快递、物流等经营单位未在经营场所人员密集区的显著位置设立禁毒警示标识、公布举报方式的", "由公安机关责令改正，给予警告", .assignment⟩
theorem rule_7458e3c7f8a3_44 (e : Evidence) :
    applyRule check_7458e3c7f8a3_44 e = result check_7458e3c7f8a3_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7458e3c7f8a3_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7458e3c7f8a3_44.response = .yes :=
  triggered_iff check_7458e3c7f8a3_44 e
example : tests check_7458e3c7f8a3_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第四十五条（节选）　违反本条例第十五条，旅馆、洗浴、茶馆、酒吧、会所、网吧等场所的经营者未在其经营场所显著位置设立禁毒警示标识、公布举报方式的，由公安机关责令改正，给予警告。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7458e3c7f8a3_45 : Rule :=
  ⟨"违反本条例第十五条，旅馆、洗浴、茶馆、酒吧、会所、网吧等场所的经营者未在其经营场所显著位置设立禁毒警示标识、公布举报方式的", "由公安机关责令改正，给予警告", .assignment⟩
theorem rule_7458e3c7f8a3_45 (e : Evidence) :
    applyRule check_7458e3c7f8a3_45 e = result check_7458e3c7f8a3_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7458e3c7f8a3_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7458e3c7f8a3_45.response = .yes :=
  triggered_iff check_7458e3c7f8a3_45 e
example : tests check_7458e3c7f8a3_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第三十八条（节选）　仲裁机构在仲裁过程中，依照规定引导当事人和解或者调解。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_626c251a338b_38 : Rule :=
  ⟨"仲裁机构在仲裁过程中", "依照规定引导当事人和解或者调解", .referral⟩
theorem rule_626c251a338b_38 (e : Evidence) :
    applyRule check_626c251a338b_38 e = result check_626c251a338b_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_626c251a338b_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_626c251a338b_38.response = .yes :=
  triggered_iff check_626c251a338b_38 e
example : tests check_626c251a338b_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第三十条（节选）　集体所有的宜林荒山由农民自筹资金承包造林的，由其林木所有权归集体和承包者共有。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e5ac3e7d973e_30 : Rule :=
  ⟨"集体所有的宜林荒山由农民自筹资金承包造林的", "由其林木所有权归集体和承包者共有", .assignment⟩
theorem rule_e5ac3e7d973e_30 (e : Evidence) :
    applyRule check_e5ac3e7d973e_30 e = result check_e5ac3e7d973e_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e5ac3e7d973e_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e5ac3e7d973e_30.response = .yes :=
  triggered_iff check_e5ac3e7d973e_30 e
example : tests check_e5ac3e7d973e_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
