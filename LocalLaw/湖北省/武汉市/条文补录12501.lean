import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第四十六条（节选）　违反本条例的规定，法律、法规明确规定了法律责任的，按照法律、法规的规定执行；没有明确规定法律责任的，按照本条例的规定承担相应的法律责任。
两处明示条件及对应事项核对
-/
def check_7833e3d77cd0_46 : Rule :=
  ⟨"违反本条例的规定，法律、法规明确规定了法律责任的", "按照法律、法规的规定执行", "没有明确规定法律责任的", "按照本条例的规定承担相应的法律责任", .independent⟩
theorem rule_7833e3d77cd0_46 (e : Evidence) :
    ((review check_7833e3d77cd0_46 e).1 = .refer check_7833e3d77cd0_46.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7833e3d77cd0_46.first = .yes) ∧
    ((review check_7833e3d77cd0_46 e).2 = .refer check_7833e3d77cd0_46.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7833e3d77cd0_46.second = .yes ∧ additional check_7833e3d77cd0_46 e = .yes) :=
  review_iff check_7833e3d77cd0_46 e
set_option maxRecDepth 4096 in
example : tests check_7833e3d77cd0_46 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第四十一条（节选）　常务委员会组成人员在审议地方性法规草案时提出的意见，涉及本市行政管理方面重大问题的，由市人民政府在闭会后进行协调；涉及其他方面的，由主任会议或者有关的专门委员会在闭会后进行协调。
两处明示条件及对应事项核对
-/
def check_e5f148387d01_41 : Rule :=
  ⟨"常务委员会组成人员在审议地方性法规草案时提出的意见，涉及本市行政管理方面重大问题的", "由市人民政府在闭会后进行协调", "涉及其他方面的", "由主任会议或者有关的专门委员会在闭会后进行协调", .independent⟩
theorem rule_e5f148387d01_41 (e : Evidence) :
    ((review check_e5f148387d01_41 e).1 = .refer check_e5f148387d01_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e5f148387d01_41.first = .yes) ∧
    ((review check_e5f148387d01_41 e).2 = .refer check_e5f148387d01_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_e5f148387d01_41.second = .yes ∧ additional check_e5f148387d01_41 e = .yes) :=
  review_iff check_e5f148387d01_41 e
set_option maxRecDepth 4096 in
example : tests check_e5f148387d01_41 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第十四条（节选）　住房租赁企业承租他人住房的，依法履行承租人义务、享有承租人权利；经出租人同意向第三人转租住房的，还依法对第三人履行出租人义务、享有出租人权利。
两处明示条件及对应事项核对
-/
def check_6d3113ccfabc_14 : Rule :=
  ⟨"住房租赁企业承租他人住房的", "依法履行承租人义务、享有承租人权利", "经出租人同意向第三人转租住房的", "还依法对第三人履行出租人义务、享有出租人权利", .independent⟩
theorem rule_6d3113ccfabc_14 (e : Evidence) :
    ((review check_6d3113ccfabc_14 e).1 = .refer check_6d3113ccfabc_14.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6d3113ccfabc_14.first = .yes) ∧
    ((review check_6d3113ccfabc_14 e).2 = .refer check_6d3113ccfabc_14.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6d3113ccfabc_14.second = .yes ∧ additional check_6d3113ccfabc_14 e = .yes) :=
  review_iff check_6d3113ccfabc_14 e
set_option maxRecDepth 4096 in
example : tests check_6d3113ccfabc_14 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第六十五条（节选）　在乡、村庄规划区范围内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡（镇）人民政府或者区人民政府确定的部门、机构责令停止建设、限期改正；拒不停止建设或者逾期不改正的，依法拆除。
后续条件和初始情形分开核对
-/
def check_052e8e0f0cf3_65 : Rule :=
  ⟨"在乡、村庄规划区范围内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "由乡（镇）人民政府或者区人民政府确定的部门、机构责令停止建设、限期改正", "拒不停止建设或者逾期不改正的", "依法拆除", .later⟩
theorem rule_052e8e0f0cf3_65 (e : Evidence) :
    ((review check_052e8e0f0cf3_65 e).1 = .refer check_052e8e0f0cf3_65.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_052e8e0f0cf3_65.first = .yes) ∧
    ((review check_052e8e0f0cf3_65 e).2 = .refer check_052e8e0f0cf3_65.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_052e8e0f0cf3_65.second = .yes ∧ additional check_052e8e0f0cf3_65 e = .yes) :=
  review_iff check_052e8e0f0cf3_65 e
set_option maxRecDepth 4096 in
example : tests check_052e8e0f0cf3_65 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第六十二条（节选）　擅自设置户外广告和不按照规范设置门面招牌的，由城市综合管理主管部门按照《武汉市市容环境卫生管理条例》的规定予以查处；在公路及其两侧建筑控制区内擅自设置户外广告的，由交通运输主管部门按照《中华人民共和国公路法》、国务院《公路安全保护条例》的规定予以查处。
两处明示条件及对应事项核对
-/
def check_3af3303b7a9b_62 : Rule :=
  ⟨"擅自设置户外广告和不按照规范设置门面招牌的", "由城市综合管理主管部门按照《武汉市市容环境卫生管理条例》的规定予以查处", "在公路及其两侧建筑控制区内擅自设置户外广告的", "由交通运输主管部门按照《中华人民共和国公路法》、国务院《公路安全保护条例》的规定予以查处", .independent⟩
theorem rule_3af3303b7a9b_62 (e : Evidence) :
    ((review check_3af3303b7a9b_62 e).1 = .refer check_3af3303b7a9b_62.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3af3303b7a9b_62.first = .yes) ∧
    ((review check_3af3303b7a9b_62 e).2 = .refer check_3af3303b7a9b_62.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3af3303b7a9b_62.second = .yes ∧ additional check_3af3303b7a9b_62 e = .yes) :=
  review_iff check_3af3303b7a9b_62 e
set_option maxRecDepth 4096 in
example : tests check_3af3303b7a9b_62 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第三十六条（节选）　违反本条例第二十条规定，擅自或者不按照保护方案在宗教活动场所进行有关活动的，由所在地的区人民政府宗教事务部门或者管委会责令停止有关活动；造成财产损失的，依法承担民事责任。
两处明示条件及对应事项核对
-/
def check_95f689ff31a6_36 : Rule :=
  ⟨"违反本条例第二十条规定，擅自或者不按照保护方案在宗教活动场所进行有关活动的", "由所在地的区人民政府宗教事务部门或者管委会责令停止有关活动", "造成财产损失的", "依法承担民事责任", .independent⟩
theorem rule_95f689ff31a6_36 (e : Evidence) :
    ((review check_95f689ff31a6_36 e).1 = .refer check_95f689ff31a6_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_95f689ff31a6_36.first = .yes) ∧
    ((review check_95f689ff31a6_36 e).2 = .refer check_95f689ff31a6_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_95f689ff31a6_36.second = .yes ∧ additional check_95f689ff31a6_36 e = .yes) :=
  review_iff check_95f689ff31a6_36 e
set_option maxRecDepth 4096 in
example : tests check_95f689ff31a6_36 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第十四条（节选）　申请巡游车（不包含区域性巡游车）经营的，向市交通运输主管部门提出申请；申请区域性巡游车经营的，向所在区行政审批部门提出申请。
两处明示条件及对应事项核对
-/
def check_4def67cc9945_14 : Rule :=
  ⟨"申请巡游车（不包含区域性巡游车）经营的", "向市交通运输主管部门提出申请", "申请区域性巡游车经营的", "向所在区行政审批部门提出申请", .independent⟩
theorem rule_4def67cc9945_14 (e : Evidence) :
    ((review check_4def67cc9945_14 e).1 = .refer check_4def67cc9945_14.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4def67cc9945_14.first = .yes) ∧
    ((review check_4def67cc9945_14 e).2 = .refer check_4def67cc9945_14.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4def67cc9945_14.second = .yes ∧ additional check_4def67cc9945_14 e = .yes) :=
  review_iff check_4def67cc9945_14 e
set_option maxRecDepth 4096 in
example : tests check_4def67cc9945_14 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第二十条（节选）　从事遗体捐献登记、接受、利用工作的人员违反本条例规定的，由其所在单位或者上级主管部门给予批评教育；情节严重的，依法给予处分。
程度条件与前段情形分开核对
-/
def check_40e4c52f193b_20 : Rule :=
  ⟨"从事遗体捐献登记、接受、利用工作的人员违反本条例规定的", "由其所在单位或者上级主管部门给予批评教育", "情节严重的", "依法给予处分", .degree⟩
theorem rule_40e4c52f193b_20 (e : Evidence) :
    ((review check_40e4c52f193b_20 e).1 = .refer check_40e4c52f193b_20.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_40e4c52f193b_20.first = .yes) ∧
    ((review check_40e4c52f193b_20 e).2 = .refer check_40e4c52f193b_20.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_40e4c52f193b_20.second = .yes ∧ additional check_40e4c52f193b_20 e = .yes) :=
  review_iff check_40e4c52f193b_20 e
set_option maxRecDepth 4096 in
example : tests check_40e4c52f193b_20 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
