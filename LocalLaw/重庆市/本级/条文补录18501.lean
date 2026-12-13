import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第二十二条（节选）　销售者违反本条例规定，向未成年人出售烟草制品或者电子烟，或者未在显著位置设置吸烟有害健康和禁止向未成年人出售烟草制品标志的，由相关监督管理部门依照《中华人民共和国未成年人保护法》的规定予以处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_7f803890da3c_22 : Rule :=
  ⟨"销售者违反本条例规定，向未成年人出售烟草制品或者电子烟，或者未在显著位置设置吸烟有害健康和禁止向未成年人出售烟草制品标志的", "由相关监督管理部门依照《中华人民共和国未成年人保护法》的规定予以处罚", .assignment⟩
theorem rule_7f803890da3c_22 (e : Evidence) :
    applyRule check_7f803890da3c_22 e = result check_7f803890da3c_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7f803890da3c_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7f803890da3c_22.response = .yes :=
  triggered_iff check_7f803890da3c_22 e
example : tests check_7f803890da3c_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第三十三条（节选）　违反本条例规定，应当由其他行政主管部门处理的，由公园管理机构提请有关行政主管部门依法处理。
按条内指引核对完整前件与指定办理分支
-/
def check_52d3e02b61e6_33 : Rule :=
  ⟨"违反本条例规定，应当由其他行政主管部门处理的", "由公园管理机构提请有关行政主管部门依法处理", .assignment⟩
theorem rule_52d3e02b61e6_33 (e : Evidence) :
    applyRule check_52d3e02b61e6_33 e = result check_52d3e02b61e6_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52d3e02b61e6_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52d3e02b61e6_33.response = .yes :=
  triggered_iff check_52d3e02b61e6_33 e
example : tests check_52d3e02b61e6_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第十条（节选）　单位或者个人设置医疗机构，按照国务院的规定应当办理设置医疗机构批准书的，应当经市、区县（自治县）卫生健康主管部门审查批准，并取得《设置医疗机构批准书》。
按条内指引核对完整前件与应办分支
-/
def check_7f757487f8e1_10 : Rule :=
  ⟨"单位或者个人设置医疗机构，按照国务院的规定应当办理设置医疗机构批准书的", "应当经市、区县（自治县）卫生健康主管部门审查批准，并取得《设置医疗机构批准书》", .duty⟩
theorem rule_7f757487f8e1_10 (e : Evidence) :
    applyRule check_7f757487f8e1_10 e = result check_7f757487f8e1_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7f757487f8e1_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7f757487f8e1_10.response = .yes :=
  triggered_iff check_7f757487f8e1_10 e
example : tests check_7f757487f8e1_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第六十五条（节选）　规划许可所依据的法律、法规、规章修改或者废止，或者所依据的客观情况发生重大变化，为了社会公共利益的需要，必须变更或者撤回规划许可的，作出规划许可的行政机关应当依法变更或者撤回规划许可，并对被许可人因此造成的直接财产损失依法给予补偿。
按条内指引核对完整前件与应办分支
-/
def check_be7bfb6ca5d0_65 : Rule :=
  ⟨"规划许可所依据的法律、法规、规章修改或者废止，或者所依据的客观情况发生重大变化，为了社会公共利益的需要，必须变更或者撤回规划许可的", "作出规划许可的行政机关应当依法变更或者撤回规划许可，并对被许可人因此造成的直接财产损失依法给予补偿", .duty⟩
theorem rule_be7bfb6ca5d0_65 (e : Evidence) :
    applyRule check_be7bfb6ca5d0_65 e = result check_be7bfb6ca5d0_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_be7bfb6ca5d0_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_be7bfb6ca5d0_65.response = .yes :=
  triggered_iff check_be7bfb6ca5d0_65 e
example : tests check_be7bfb6ca5d0_65 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第十四条（节选）　插置国旗，应当将国旗置于显著位置，采用垂直或者倾斜的方式，倾斜时旗杆与垂直线的夹角应当在20度之内，室内设有主席台或者讲台的，应当置于主席台正后侧或者主席台两侧。
按条内指引核对完整前件与应办分支
-/
def check_493407d72339_14 : Rule :=
  ⟨"插置国旗，应当将国旗置于显著位置，采用垂直或者倾斜的方式，倾斜时旗杆与垂直线的夹角应当在20度之内，室内设有主席台或者讲台的", "应当置于主席台正后侧或者主席台两侧", .duty⟩
theorem rule_493407d72339_14 (e : Evidence) :
    applyRule check_493407d72339_14 e = result check_493407d72339_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_493407d72339_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_493407d72339_14.response = .yes :=
  triggered_iff check_493407d72339_14 e
example : tests check_493407d72339_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第五十三条（节选）　依法必须进行招标的项目，合同因故未履行完毕，未履行部分达到必须招标规模标准的，应当依法重新招标。
按条内指引核对完整前件与应办分支
-/
def check_52e643524797_53 : Rule :=
  ⟨"依法必须进行招标的项目，合同因故未履行完毕，未履行部分达到必须招标规模标准的", "应当依法重新招标", .duty⟩
theorem rule_52e643524797_53 (e : Evidence) :
    applyRule check_52e643524797_53 e = result check_52e643524797_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52e643524797_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52e643524797_53.response = .yes :=
  triggered_iff check_52e643524797_53 e
example : tests check_52e643524797_53 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第五十六条（节选）　依法必须进行招标的项目实行公开招标的，招标公告、资格预审公告，资格预审文件、招标文件应当在国务院发展改革部门和市发展改革部门指定媒介上公开发布。
按条内指引核对完整前件与应办分支
-/
def check_52e643524797_56 : Rule :=
  ⟨"依法必须进行招标的项目实行公开招标的", "招标公告、资格预审公告，资格预审文件、招标文件应当在国务院发展改革部门和市发展改革部门指定媒介上公开发布", .duty⟩
theorem rule_52e643524797_56 (e : Evidence) :
    applyRule check_52e643524797_56 e = result check_52e643524797_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52e643524797_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52e643524797_56.response = .yes :=
  triggered_iff check_52e643524797_56 e
example : tests check_52e643524797_56 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第十二条（节选）　实行实名制管理的客运码头应当对旅客的身份证件进行查验，对身份不明或者拒绝身份查验的，应当拒绝提供服务；
按条内指引核对完整前件与应办分支
-/
def check_52985f94780a_12 : Rule :=
  ⟨"实行实名制管理的客运码头应当对旅客的身份证件进行查验，对身份不明或者拒绝身份查验的", "应当拒绝提供服务", .duty⟩
theorem rule_52985f94780a_12 (e : Evidence) :
    applyRule check_52985f94780a_12 e = result check_52985f94780a_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52985f94780a_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52985f94780a_12.response = .yes :=
  triggered_iff check_52985f94780a_12 e
example : tests check_52985f94780a_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第七十条（节选）　单位违反本条例第三十四条第一款、第四十七条第一款规定，有下列行为之一的，由消防救援机构责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_e044c29a15fc_70 : Rule :=
  ⟨"单位违反本条例第三十四条第一款、第四十七条第一款规定，有下列行为之一的", "由消防救援机构责令限期改正", .assignment⟩
theorem rule_e044c29a15fc_70 (e : Evidence) :
    applyRule check_e044c29a15fc_70 e = result check_e044c29a15fc_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e044c29a15fc_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e044c29a15fc_70.response = .yes :=
  triggered_iff check_e044c29a15fc_70 e
example : tests check_e044c29a15fc_70 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第十五条（节选）　取得港口岸线使用许可后有下列情形之一的，由港口岸线使用许可机关依法收回港口岸线使用权，注销港口岸线使用许可证，并向社会公布。
按条内指引核对完整前件与指定办理分支
-/
def check_cc0e1a55e400_15 : Rule :=
  ⟨"取得港口岸线使用许可后有下列情形之一的", "由港口岸线使用许可机关依法收回港口岸线使用权，注销港口岸线使用许可证，并向社会公布", .assignment⟩
theorem rule_cc0e1a55e400_15 (e : Evidence) :
    applyRule check_cc0e1a55e400_15 e = result check_cc0e1a55e400_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc0e1a55e400_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc0e1a55e400_15.response = .yes :=
  triggered_iff check_cc0e1a55e400_15 e
example : tests check_cc0e1a55e400_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第三十五条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼，当事人逾期不申请复议，也不提起行政诉讼，又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
按条内指引核对完整前件与指定办理分支
-/
def check_bd80839530a4_35 : Rule :=
  ⟨"当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼，当事人逾期不申请复议，也不提起行政诉讼，又不履行处罚决定的", "由作出处罚决定的机关申请人民法院强制执行", .assignment⟩
theorem rule_bd80839530a4_35 (e : Evidence) :
    applyRule check_bd80839530a4_35 e = result check_bd80839530a4_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd80839530a4_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd80839530a4_35.response = .yes :=
  triggered_iff check_bd80839530a4_35 e
example : tests check_bd80839530a4_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第九十七条（节选）　涉及吊销排污许可证、责令排污者停止生产或者关闭、责令建设项目停止建设或者生产以及对个人处以二千元以上、对单位处以五万元以上罚款的案件，实施行政处罚的机关应当在作出行政处罚决定前告知当事人有要求举行听证的权利，当事人要求听证的，应当举行听证。
按条内指引核对完整前件与应办分支
-/
def check_35b3ceb95a12_97 : Rule :=
  ⟨"涉及吊销排污许可证、责令排污者停止生产或者关闭、责令建设项目停止建设或者生产以及对个人处以二千元以上、对单位处以五万元以上罚款的案件，实施行政处罚的机关应当在作出行政处罚决定前告知当事人有要求举行听证的权利，当事人要求听证的", "应当举行听证", .duty⟩
theorem rule_35b3ceb95a12_97 (e : Evidence) :
    applyRule check_35b3ceb95a12_97 e = result check_35b3ceb95a12_97.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_35b3ceb95a12_97.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_35b3ceb95a12_97.response = .yes :=
  triggered_iff check_35b3ceb95a12_97 e
example : tests check_35b3ceb95a12_97 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第五条（节选）　行政事业性收费的规定应当公布，未经公布的，不得作为收费依据。
按条内指引核对完整前件与禁止分支
-/
def check_c7cd60342733_5 : Rule :=
  ⟨"行政事业性收费的规定应当公布，未经公布的", "不得作为收费依据", .ban⟩
theorem rule_c7cd60342733_5 (e : Evidence) :
    applyRule check_c7cd60342733_5 e = result check_c7cd60342733_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7cd60342733_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7cd60342733_5.response = .yes :=
  triggered_iff check_c7cd60342733_5 e
example : tests check_c7cd60342733_5 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第三十二条（节选）　计量行政执法人员应当秉公执法，实施监督检查时，应当有两名以上执法人员参加，并出示执法证件。
按条内指引核对完整前件与应办分支
-/
def check_450c84cac489_32 : Rule :=
  ⟨"计量行政执法人员应当秉公执法，实施监督检查时", "应当有两名以上执法人员参加，并出示执法证件", .duty⟩
theorem rule_450c84cac489_32 (e : Evidence) :
    applyRule check_450c84cac489_32 e = result check_450c84cac489_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_450c84cac489_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_450c84cac489_32.response = .yes :=
  triggered_iff check_450c84cac489_32 e
example : tests check_450c84cac489_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第十三条（节选）　轨道交通建设必须利用相邻土地、建（构）筑物进行勘察、监测、鉴定等活动的，该土地、建（构）筑物的权利人应当提供必要的便利。
按条内指引核对完整前件与应办分支
-/
def check_ffbbccced29c_13 : Rule :=
  ⟨"轨道交通建设必须利用相邻土地、建（构）筑物进行勘察、监测、鉴定等活动的", "该土地、建（构）筑物的权利人应当提供必要的便利", .duty⟩
theorem rule_ffbbccced29c_13 (e : Evidence) :
    applyRule check_ffbbccced29c_13 e = result check_ffbbccced29c_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ffbbccced29c_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ffbbccced29c_13.response = .yes :=
  triggered_iff check_ffbbccced29c_13 e
example : tests check_ffbbccced29c_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第四十二条（节选）　国家工作人员违反本条例规定，有下列行为之一的，由林业主管部门提出建议，所在单位或其上级主管机关给予行政处分。
按条内指引核对完整前件与指定办理分支
-/
def check_57f5748c07d4_42 : Rule :=
  ⟨"国家工作人员违反本条例规定，有下列行为之一的", "由林业主管部门提出建议，所在单位或其上级主管机关给予行政处分", .assignment⟩
theorem rule_57f5748c07d4_42 (e : Evidence) :
    applyRule check_57f5748c07d4_42 e = result check_57f5748c07d4_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_57f5748c07d4_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_57f5748c07d4_42.response = .yes :=
  triggered_iff check_57f5748c07d4_42 e
example : tests check_57f5748c07d4_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第四十条（节选）　依照本条例规定，应当由文化主管部门依法处理的违法行为，已实行文化综合行政执法改革的，由文化综合行政执法机构依法处理。
按条内指引核对完整前件与指定办理分支
-/
def check_004e049e1fa0_40 : Rule :=
  ⟨"依照本条例规定，应当由文化主管部门依法处理的违法行为，已实行文化综合行政执法改革的", "由文化综合行政执法机构依法处理", .assignment⟩
theorem rule_004e049e1fa0_40 (e : Evidence) :
    applyRule check_004e049e1fa0_40 e = result check_004e049e1fa0_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_004e049e1fa0_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_004e049e1fa0_40.response = .yes :=
  triggered_iff check_004e049e1fa0_40 e
example : tests check_004e049e1fa0_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
