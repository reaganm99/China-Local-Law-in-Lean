import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第三十条（节选）　对利用采获信息为公安机关查处违法犯罪活动提供重要线索或者证据，以及利用技防系统制止犯罪活动的单位和个人，由公安机关给予表彰或者奖励。
事项与原文指定办理方
-/
def check_e126017d3aba_30 : Rule :=
  ⟨"对利用采获信息为公安机关查处违法犯罪活动提供重要线索或者证据，以及利用技防系统制止犯罪活动的单位和个人，", "由公安机关给予表彰或者奖励", .assignment⟩
theorem rule_e126017d3aba_30 (e : Evidence) :
    applyRule check_e126017d3aba_30 e = result check_e126017d3aba_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e126017d3aba_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e126017d3aba_30.response = .yes :=
  triggered_iff check_e126017d3aba_30 e
example : tests check_e126017d3aba_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第二十条（节选）　发包方的权利、义务由分立、合并后的单位以及变更后的法定代表人行使和履行。
事项与原文指定办理方
-/
def check_77494c24e603_20 : Rule :=
  ⟨"发包方的权利、义务", "由分立、合并后的单位以及变更后的法定代表人行使和履行", .assignment⟩
theorem rule_77494c24e603_20 (e : Evidence) :
    applyRule check_77494c24e603_20 e = result check_77494c24e603_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_77494c24e603_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_77494c24e603_20.response = .yes :=
  triggered_iff check_77494c24e603_20 e
example : tests check_77494c24e603_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第十八条（节选）　本条例具体应用中的问题，由省公安机关负责解释。
事项与原文指定办理方
-/
def check_444a3ba97230_18 : Rule :=
  ⟨"本条例具体应用中的问题，", "由省公安机关负责解释", .assignment⟩
theorem rule_444a3ba97230_18 (e : Evidence) :
    applyRule check_444a3ba97230_18 e = result check_444a3ba97230_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_444a3ba97230_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_444a3ba97230_18.response = .yes :=
  triggered_iff check_444a3ba97230_18 e
example : tests check_444a3ba97230_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第十九条（节选）　归侨学生、归侨子女、华侨子女在我省报考普通高等学校，低于所报录取学校调档分数线的，按照省人民政府规定的降分标准提供档案，由学校审查录取；
事项与原文指定办理方
-/
def check_81124c499603_19 : Rule :=
  ⟨"归侨学生、归侨子女、华侨子女在我省报考普通高等学校，低于所报录取学校调档分数线的，按照省人民政府规定的降分标准提供档案，", "由学校审查录取", .assignment⟩
theorem rule_81124c499603_19 (e : Evidence) :
    applyRule check_81124c499603_19 e = result check_81124c499603_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_81124c499603_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_81124c499603_19.response = .yes :=
  triggered_iff check_81124c499603_19 e
example : tests check_81124c499603_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省实施资源税法授权事项的方案》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e50b04a0e50
原文节选
第三条（节选）　自然灾害或者意外事故的具体情形由县级以上人民政府主管部门根据权限认定。
事项与原文指定办理方
-/
def check_b2a3ffcb0c1a_3 : Rule :=
  ⟨"自然灾害或者意外事故的具体情形", "由县级以上人民政府主管部门根据权限认定", .assignment⟩
theorem rule_b2a3ffcb0c1a_3 (e : Evidence) :
    applyRule check_b2a3ffcb0c1a_3 e = result check_b2a3ffcb0c1a_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b2a3ffcb0c1a_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b2a3ffcb0c1a_3.response = .yes :=
  triggered_iff check_b2a3ffcb0c1a_3 e
example : tests check_b2a3ffcb0c1a_3 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第六条（节选）　对于在文化市场的建设和管理工作中取得显著成绩的单位和个人，对检举揭发违法经营活动的有功人员，由县以上人民政府或者文化和旅游行政部门给予表彰或者奖励。
事项与原文指定办理方
-/
def check_808fd3eea8c1_6 : Rule :=
  ⟨"对于在文化市场的建设和管理工作中取得显著成绩的单位和个人，对检举揭发违法经营活动的有功人员，", "由县以上人民政府或者文化和旅游行政部门给予表彰或者奖励", .assignment⟩
theorem rule_808fd3eea8c1_6 (e : Evidence) :
    applyRule check_808fd3eea8c1_6 e = result check_808fd3eea8c1_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_808fd3eea8c1_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_808fd3eea8c1_6.response = .yes :=
  triggered_iff check_808fd3eea8c1_6 e
example : tests check_808fd3eea8c1_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第二十三条（节选）　发生在文化市场中的赌博和色情服务活动，由公安机关依照有关法律、法规的规定予以处罚。
事项与原文指定办理方
-/
def check_808fd3eea8c1_23 : Rule :=
  ⟨"发生在文化市场中的赌博和色情服务活动，", "由公安机关依照有关法律、法规的规定予以处罚", .assignment⟩
theorem rule_808fd3eea8c1_23 (e : Evidence) :
    applyRule check_808fd3eea8c1_23 e = result check_808fd3eea8c1_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_808fd3eea8c1_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_808fd3eea8c1_23.response = .yes :=
  triggered_iff check_808fd3eea8c1_23 e
example : tests check_808fd3eea8c1_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第四十条（节选）　擅自进行胎儿性别鉴定的当事人、责任者及其单位，由县以上卫生行政部门按每例处以1000元至2000元罚款，并没收责任者及其单位的全部非法所得，并视情节给予行政处分；
事项与原文指定办理方
-/
def check_e4c371b8f299_40 : Rule :=
  ⟨"擅自进行胎儿性别鉴定的当事人、责任者及其单位，", "由县以上卫生行政部门按每例处以1000元至2000元罚款，并没收责任者及其单位的全部非法所得，并视情节给予行政处分", .assignment⟩
theorem rule_e4c371b8f299_40 (e : Evidence) :
    applyRule check_e4c371b8f299_40 e = result check_e4c371b8f299_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4c371b8f299_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4c371b8f299_40.response = .yes :=
  triggered_iff check_e4c371b8f299_40 e
example : tests check_e4c371b8f299_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第三十二条（节选）　对编制水土保持方案的大中型生产建设项目以及在国家级或者省级水土流失重点预防区和重点治理区内的生产建设项目，由生产建设单位自行或者委托有关机构对生产建设活动造成的水土流失进行监测。
事项与原文指定办理方
-/
def check_f7223c0aa50d_32 : Rule :=
  ⟨"对编制水土保持方案的大中型生产建设项目以及在国家级或者省级水土流失重点预防区和重点治理区内的生产建设项目，", "由生产建设单位自行或者委托有关机构对生产建设活动造成的水土流失进行监测", .assignment⟩
theorem rule_f7223c0aa50d_32 (e : Evidence) :
    applyRule check_f7223c0aa50d_32 e = result check_f7223c0aa50d_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7223c0aa50d_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7223c0aa50d_32.response = .yes :=
  triggered_iff check_f7223c0aa50d_32 e
example : tests check_f7223c0aa50d_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第五十七条（节选）　前款规定场所的具体标准由省公安机关、省消防救援机构制定，并向社会公布。
事项与原文指定办理方
-/
def check_7de84bb45287_57 : Rule :=
  ⟨"前款规定场所的具体标准", "由省公安机关、省消防救援机构制定，并向社会公布", .assignment⟩
theorem rule_7de84bb45287_57 (e : Evidence) :
    applyRule check_7de84bb45287_57 e = result check_7de84bb45287_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7de84bb45287_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7de84bb45287_57.response = .yes :=
  triggered_iff check_7de84bb45287_57 e
example : tests check_7de84bb45287_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第二十五条（节选）　大连湾渔港由辽宁省大连海洋渔业集团公司行使法人财产权和港务管理权；
事项与原文指定办理方
-/
def check_6749f98a0a72_25 : Rule :=
  ⟨"大连湾渔港", "由辽宁省大连海洋渔业集团公司行使法人财产权和港务管理权", .assignment⟩
theorem rule_6749f98a0a72_25 (e : Evidence) :
    applyRule check_6749f98a0a72_25 e = result check_6749f98a0a72_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6749f98a0a72_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6749f98a0a72_25.response = .yes :=
  triggered_iff check_6749f98a0a72_25 e
example : tests check_6749f98a0a72_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第四十四条（节选）　违反本条例规定，由有关部门依照《中华人民共和国突发事件应对法》等有关法律法规的规定予以处罚。
事项与原文指定办理方
-/
def check_d8ce8b1f2201_44 : Rule :=
  ⟨"违反本条例规定，", "由有关部门依照《中华人民共和国突发事件应对法》等有关法律法规的规定予以处罚", .assignment⟩
theorem rule_d8ce8b1f2201_44 (e : Evidence) :
    applyRule check_d8ce8b1f2201_44 e = result check_d8ce8b1f2201_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d8ce8b1f2201_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d8ce8b1f2201_44.response = .yes :=
  triggered_iff check_d8ce8b1f2201_44 e
example : tests check_d8ce8b1f2201_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第四十三条（节选）　本条例规定的行政处罚，由县以上计量行政部门和有关部门按照有关规定处罚。
事项与原文指定办理方
-/
def check_f7b27afeea21_43 : Rule :=
  ⟨"本条例规定的行政处罚，", "由县以上计量行政部门和有关部门按照有关规定处罚", .assignment⟩
theorem rule_f7b27afeea21_43 (e : Evidence) :
    applyRule check_f7b27afeea21_43 e = result check_f7b27afeea21_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7b27afeea21_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7b27afeea21_43.response = .yes :=
  triggered_iff check_f7b27afeea21_43 e
example : tests check_f7b27afeea21_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第三十五条（节选）　违反本条例规定，由有关行政主管部门依照《中华人民共和国防沙治沙法》《中华人民共和国森林法》《中华人民共和国草原法》《中华人民共和国水土保持法》《中华人民共和国土地管理法》《中华人民共和国环境保护法》等有关法律法规的规定予以处罚。
事项与原文指定办理方
-/
def check_d260a09f575a_35 : Rule :=
  ⟨"违反本条例规定，", "由有关行政主管部门依照《中华人民共和国防沙治沙法》《中华人民共和国森林法》《中华人民共和国草原法》《中华人民共和国水土保持法》《中华人民共和国土地管理法》《中华人民共和国环境保护法》等有关法律法规的规定予以处罚", .assignment⟩
theorem rule_d260a09f575a_35 (e : Evidence) :
    applyRule check_d260a09f575a_35 e = result check_d260a09f575a_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d260a09f575a_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d260a09f575a_35.response = .yes :=
  triggered_iff check_d260a09f575a_35 e
example : tests check_d260a09f575a_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第三十五条（节选）　违反本条例规定的其他行为，由高速公路管理部门或者公安交通管理部门按照《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、国务院《公路安全保护条例》等法律、行政法规规定处罚。
事项与原文指定办理方
-/
def check_8f1a263e830b_35 : Rule :=
  ⟨"违反本条例规定的其他行为，", "由高速公路管理部门或者公安交通管理部门按照《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、国务院《公路安全保护条例》等法律、行政法规规定处罚", .assignment⟩
theorem rule_8f1a263e830b_35 (e : Evidence) :
    applyRule check_8f1a263e830b_35 e = result check_8f1a263e830b_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8f1a263e830b_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8f1a263e830b_35.response = .yes :=
  triggered_iff check_8f1a263e830b_35 e
example : tests check_8f1a263e830b_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
