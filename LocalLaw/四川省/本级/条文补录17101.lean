import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第四十六条（节选）　违反本办法其他规定的，依照《中华人民共和国水法》、《中华人民共和国防洪法》等有关法律、法规的规定处理。
明列前提下的处理依据转引核对
-/
def check_86573cdf3649_46 : Rule :=
  ⟨"违反本办法其他规定的", "依照《中华人民共和国水法》、《中华人民共和国防洪法》等有关法律、法规的规定处理", .refer⟩
theorem rule_86573cdf3649_46 (e : Evidence) :
    inspectCase check_86573cdf3649_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_86573cdf3649_46.situation = .yes ∧ e.responseScope check_86573cdf3649_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_86573cdf3649_46.branch e = .yes ∧
    e.record check_86573cdf3649_46.branch check_86573cdf3649_46.response = .yes :=
  documented_iff check_86573cdf3649_46 e
example : tests check_86573cdf3649_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第五十三条（节选）　发生道路交通事故后，一方当事人未立即停车，不保护现场，或者有条件报案而不及时报案，致使事故基本事实无法查清的，承担全部责任。
明列前提下的追责前提及认定核对
-/
def check_89eb25c392be_53 : Rule :=
  ⟨"发生道路交通事故后，一方当事人未立即停车，不保护现场，或者有条件报案而不及时报案，致使事故基本事实无法查清的", "承担全部责任", .liability⟩
theorem rule_89eb25c392be_53 (e : Evidence) :
    inspectCase check_89eb25c392be_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89eb25c392be_53.situation = .yes ∧ e.responseScope check_89eb25c392be_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89eb25c392be_53.branch e = .yes ∧
    e.record check_89eb25c392be_53.branch check_89eb25c392be_53.response = .yes :=
  documented_iff check_89eb25c392be_53 e
example : tests check_89eb25c392be_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第七十六条（节选）　机动车安全技术检验机构不按照国家相关安全技术标准进行检验，出具虚假检验结果的，由公安机关交通管理部门处所收检验费用十倍罚款。
明列前提下的处罚条件及认定核对
-/
def check_89eb25c392be_76 : Rule :=
  ⟨"机动车安全技术检验机构不按照国家相关安全技术标准进行检验，出具虚假检验结果的", "由公安机关交通管理部门处所收检验费用十倍罚款", .impose⟩
theorem rule_89eb25c392be_76 (e : Evidence) :
    inspectCase check_89eb25c392be_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89eb25c392be_76.situation = .yes ∧ e.responseScope check_89eb25c392be_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89eb25c392be_76.branch e = .yes ∧
    e.record check_89eb25c392be_76.branch check_89eb25c392be_76.response = .yes :=
  documented_iff check_89eb25c392be_76 e
example : tests check_89eb25c392be_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第三十四条（节选）　隐匿、转移、变卖、毁损被产品质量监督部门或者工商行政管理部门查封、扣押的物品的，处被隐匿、转移、变卖、毁损物品货值金额等值以上3倍以下的罚款；
明列前提下的处罚条件及认定核对
-/
def check_cbb4cd943c9c_34 : Rule :=
  ⟨"隐匿、转移、变卖、毁损被产品质量监督部门或者工商行政管理部门查封、扣押的物品的", "处被隐匿、转移、变卖、毁损物品货值金额等值以上3倍以下的罚款", .impose⟩
theorem rule_cbb4cd943c9c_34 (e : Evidence) :
    inspectCase check_cbb4cd943c9c_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbb4cd943c9c_34.situation = .yes ∧ e.responseScope check_cbb4cd943c9c_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbb4cd943c9c_34.branch e = .yes ∧
    e.record check_cbb4cd943c9c_34.branch check_cbb4cd943c9c_34.response = .yes :=
  documented_iff check_cbb4cd943c9c_34 e
example : tests check_cbb4cd943c9c_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第三十一条（节选）　打击、报复、诬陷见义勇为人员的，依法给予处分；
明列前提下的处分对象及认定核对
-/
def check_4596a561c399_31 : Rule :=
  ⟨"打击、报复、诬陷见义勇为人员的", "依法给予处分", .discipline⟩
theorem rule_4596a561c399_31 (e : Evidence) :
    inspectCase check_4596a561c399_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4596a561c399_31.situation = .yes ∧ e.responseScope check_4596a561c399_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4596a561c399_31.branch e = .yes ∧
    e.record check_4596a561c399_31.branch check_4596a561c399_31.response = .yes :=
  documented_iff check_4596a561c399_31 e
example : tests check_4596a561c399_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
