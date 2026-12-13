import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第三十五条（节选）　辅警牺牲符合烈士评定条件的，按照法定程序申报办理；被评定为烈士的，其遗属依法享受有关抚恤优待。
两处明示条件及对应事项核对
-/
def check_69c4d6e20a33_35 : Rule :=
  ⟨"辅警牺牲符合烈士评定条件的", "按照法定程序申报办理", "被评定为烈士的", "其遗属依法享受有关抚恤优待", .independent⟩
theorem rule_69c4d6e20a33_35 (e : Evidence) :
    ((review check_69c4d6e20a33_35 e).1 = .refer check_69c4d6e20a33_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_69c4d6e20a33_35.first = .yes) ∧
    ((review check_69c4d6e20a33_35 e).2 = .refer check_69c4d6e20a33_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_69c4d6e20a33_35.second = .yes ∧ additional check_69c4d6e20a33_35 e = .yes) :=
  review_iff check_69c4d6e20a33_35 e
set_option maxRecDepth 4096 in
example : tests check_69c4d6e20a33_35 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第二十六条（节选）　司法鉴定人进行司法鉴定，有国家标准、行业标准和技术规范的，适用国家标准、行业标准和技术规范；没有国家标准、行业标准和技术规范的，适用团体标准或者该专业领域多数专家认可的技术方法。
两处明示条件及对应事项核对
-/
def check_48d2c42b3aa9_26 : Rule :=
  ⟨"司法鉴定人进行司法鉴定，有国家标准、行业标准和技术规范的", "适用国家标准、行业标准和技术规范", "没有国家标准、行业标准和技术规范的", "适用团体标准或者该专业领域多数专家认可的技术方法", .independent⟩
theorem rule_48d2c42b3aa9_26 (e : Evidence) :
    ((review check_48d2c42b3aa9_26 e).1 = .refer check_48d2c42b3aa9_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_48d2c42b3aa9_26.first = .yes) ∧
    ((review check_48d2c42b3aa9_26 e).2 = .refer check_48d2c42b3aa9_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_48d2c42b3aa9_26.second = .yes ∧ additional check_48d2c42b3aa9_26 e = .yes) :=
  review_iff check_48d2c42b3aa9_26 e
set_option maxRecDepth 4096 in
example : tests check_48d2c42b3aa9_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第三十八条（节选）　市和区人民政府职能部门违反本条例规定，将职责范围内的事项转交给居民委员会承担或者直接给居民委员会安排工作任务的，由本级人民政府予以纠正、通报批评；情节较重的，对负有直接责任的主管人员和其他直接责任人员给予警告或者记过处分。
程度条件与前段情形分开核对
-/
def check_142b5a1330fc_38 : Rule :=
  ⟨"市和区人民政府职能部门违反本条例规定，将职责范围内的事项转交给居民委员会承担或者直接给居民委员会安排工作任务的", "由本级人民政府予以纠正、通报批评", "情节较重的", "对负有直接责任的主管人员和其他直接责任人员给予警告或者记过处分", .degree⟩
theorem rule_142b5a1330fc_38 (e : Evidence) :
    ((review check_142b5a1330fc_38 e).1 = .refer check_142b5a1330fc_38.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_142b5a1330fc_38.first = .yes) ∧
    ((review check_142b5a1330fc_38 e).2 = .refer check_142b5a1330fc_38.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_142b5a1330fc_38.second = .yes ∧ additional check_142b5a1330fc_38 e = .yes) :=
  review_iff check_142b5a1330fc_38 e
set_option maxRecDepth 4096 in
example : tests check_142b5a1330fc_38 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第二十二条（节选）　国家工作人员搭建违法建筑的，应当主动拆除；拒不拆除或者阻碍违法建筑查处工作的，由拆违实施部门将有关情况书面告知其所在单位或者监察机关，并建议依法给予处分。
后续条件和初始情形分开核对
-/
def check_074fa8033073_22 : Rule :=
  ⟨"国家工作人员搭建违法建筑的", "应当主动拆除", "拒不拆除或者阻碍违法建筑查处工作的", "由拆违实施部门将有关情况书面告知其所在单位或者监察机关，并建议依法给予处分", .later⟩
theorem rule_074fa8033073_22 (e : Evidence) :
    ((review check_074fa8033073_22 e).1 = .refer check_074fa8033073_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_074fa8033073_22.first = .yes) ∧
    ((review check_074fa8033073_22 e).2 = .refer check_074fa8033073_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_074fa8033073_22.second = .yes ∧ additional check_074fa8033073_22 e = .yes) :=
  review_iff check_074fa8033073_22 e
set_option maxRecDepth 4096 in
example : tests check_074fa8033073_22 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第十二条（节选）　区、县卫生行政部门在收到申请之日起三十日内作出审查决定，对审查合格的，发给《母婴保健技术服务执业许可证》；对审查不合格的，说明理由并书面通知申请人。
两处明示条件及对应事项核对
-/
def check_014077948906_12 : Rule :=
  ⟨"区、县卫生行政部门在收到申请之日起三十日内作出审查决定，对审查合格的", "发给《母婴保健技术服务执业许可证》", "对审查不合格的", "说明理由并书面通知申请人", .independent⟩
theorem rule_014077948906_12 (e : Evidence) :
    ((review check_014077948906_12 e).1 = .refer check_014077948906_12.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_014077948906_12.first = .yes) ∧
    ((review check_014077948906_12 e).2 = .refer check_014077948906_12.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_014077948906_12.second = .yes ∧ additional check_014077948906_12 e = .yes) :=
  review_iff check_014077948906_12 e
set_option maxRecDepth 4096 in
example : tests check_014077948906_12 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第十七条（节选）　设置横跨道路的管道、横幅等物体的，物体下沿距地面不得小于五点二米；在沿街建筑物上向人行道延伸物体的，物体下沿距地面不得小于二点五米，物体边缘距车行道不得小于零点二米。
两处明示条件及对应事项核对
-/
def check_6554fedcb342_17 : Rule :=
  ⟨"设置横跨道路的管道、横幅等物体的", "物体下沿距地面不得小于五点二米", "在沿街建筑物上向人行道延伸物体的", "物体下沿距地面不得小于二点五米，物体边缘距车行道不得小于零点二米", .independent⟩
theorem rule_6554fedcb342_17 (e : Evidence) :
    ((review check_6554fedcb342_17 e).1 = .refer check_6554fedcb342_17.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6554fedcb342_17.first = .yes) ∧
    ((review check_6554fedcb342_17 e).2 = .refer check_6554fedcb342_17.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6554fedcb342_17.second = .yes ∧ additional check_6554fedcb342_17 e = .yes) :=
  review_iff check_6554fedcb342_17 e
set_option maxRecDepth 4096 in
example : tests check_6554fedcb342_17 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第二十三条（节选）　从事遗体捐献登记、接受工作的人员违反本条例规定的，由其所在单位或者上级主管部门给予批评教育；情节严重的，给予处分。
程度条件与前段情形分开核对
-/
def check_ab8a3b0368e8_23 : Rule :=
  ⟨"从事遗体捐献登记、接受工作的人员违反本条例规定的", "由其所在单位或者上级主管部门给予批评教育", "情节严重的", "给予处分", .degree⟩
theorem rule_ab8a3b0368e8_23 (e : Evidence) :
    ((review check_ab8a3b0368e8_23 e).1 = .refer check_ab8a3b0368e8_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ab8a3b0368e8_23.first = .yes) ∧
    ((review check_ab8a3b0368e8_23 e).2 = .refer check_ab8a3b0368e8_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ab8a3b0368e8_23.second = .yes ∧ additional check_ab8a3b0368e8_23 e = .yes) :=
  review_iff check_ab8a3b0368e8_23 e
set_option maxRecDepth 4096 in
example : tests check_ab8a3b0368e8_23 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第一百一十三条（节选）　市场监督管理、农业农村等部门未依法履行食品安全监督管理法定职责或者日常监督检查不到位，滥用职权、玩忽职守、徇私舞弊的，依法对直接负责的主管人员和其他直接责任人员给予警告、记过、记大过、降级、撤职或者开除的处分；造成严重后果的，其主要负责人还应当依法引咎辞职。
两处明示条件及对应事项核对
-/
def check_aabc3adf7d85_113 : Rule :=
  ⟨"市场监督管理、农业农村等部门未依法履行食品安全监督管理法定职责或者日常监督检查不到位，滥用职权、玩忽职守、徇私舞弊的", "依法对直接负责的主管人员和其他直接责任人员给予警告、记过、记大过、降级、撤职或者开除的处分", "造成严重后果的", "其主要负责人还应当依法引咎辞职", .independent⟩
theorem rule_aabc3adf7d85_113 (e : Evidence) :
    ((review check_aabc3adf7d85_113 e).1 = .refer check_aabc3adf7d85_113.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_aabc3adf7d85_113.first = .yes) ∧
    ((review check_aabc3adf7d85_113 e).2 = .refer check_aabc3adf7d85_113.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_aabc3adf7d85_113.second = .yes ∧ additional check_aabc3adf7d85_113 e = .yes) :=
  review_iff check_aabc3adf7d85_113 e
set_option maxRecDepth 4096 in
example : tests check_aabc3adf7d85_113 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
