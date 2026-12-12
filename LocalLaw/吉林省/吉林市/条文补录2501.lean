import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第五十九条（节选）　在法规草案起草过程中，应当充分进行调研、论证，
办理程度核对
-/
def check_e18200e5f990_59 : Rule := ⟨"在法规草案起草过程中，", .quality, "充分", "进行调研、论证"⟩
theorem rule_e18200e5f990_59 (e : Evidence) :
    review check_e18200e5f990_59 e = .met ↔ fulfilled check_e18200e5f990_59 e :=
  met_iff check_e18200e5f990_59 e
example : tests check_e18200e5f990_59 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第六十八条（节选）　立法经费应当根据当年立法计划列入市财政预算，
行动与明示依据核对
-/
def check_e18200e5f990_68 : Rule := ⟨"立法经费", .reference, "根据当年立法计划", "列入市财政预算"⟩
theorem rule_e18200e5f990_68 (e : Evidence) :
    review check_e18200e5f990_68 e = .met ↔ fulfilled check_e18200e5f990_68 e :=
  met_iff check_e18200e5f990_68 e
example : tests check_e18200e5f990_68 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第八条（节选）　城市五百平方米以上的公共绿地、居住区绿地、风景林地、防护绿地和公共建筑附属绿地园林绿化工程，建设单位必须按照批准的设计方案进行绿化。
行动与明示依据核对
-/
def check_64316005f936_8 : Rule := ⟨"城市五百平方米以上的公共绿地、居住区绿地、风景林地、防护绿地和公共建筑附属绿地园林绿化工程，建设单位", .reference, "按照批准的设计方案", "进行绿化"⟩
theorem rule_64316005f936_8 (e : Evidence) :
    review check_64316005f936_8 e = .met ↔ fulfilled check_64316005f936_8 e :=
  met_iff check_64316005f936_8 e
example : tests check_64316005f936_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第四十九条（节选）　城市污水处理运营单位，应当按照设计要求进行污水处理，
行动与明示依据核对
-/
def check_0ecadfda04d0_49 : Rule := ⟨"城市污水处理运营单位，", .reference, "按照设计要求", "进行污水处理"⟩
theorem rule_0ecadfda04d0_49 (e : Evidence) :
    review check_0ecadfda04d0_49 e = .met ↔ fulfilled check_0ecadfda04d0_49 e :=
  met_iff check_0ecadfda04d0_49 e
example : tests check_0ecadfda04d0_49 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第九条（节选）　房屋权利的取得、转移、变更及灭失等，权利人应当依法申请登记。
行动合法性核对
-/
def check_eb81c31c59b4_9 : Rule := ⟨"房屋权利的取得、转移、变更及灭失等，权利人", .lawful, "依法", "申请登记"⟩
theorem rule_eb81c31c59b4_9 (e : Evidence) :
    review check_eb81c31c59b4_9 e = .met ↔ fulfilled check_eb81c31c59b4_9 e :=
  met_iff check_eb81c31c59b4_9 e
example : tests check_eb81c31c59b4_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第四十条（节选）　司法机关、行政机关（预）查封房屋权属，应当依法办理房屋权属查封登记。
行动合法性核对
-/
def check_eb81c31c59b4_40 : Rule := ⟨"司法机关、行政机关（预）查封房屋权属，", .lawful, "依法", "办理房屋权属查封登记"⟩
theorem rule_eb81c31c59b4_40 (e : Evidence) :
    review check_eb81c31c59b4_40 e = .met ↔ fulfilled check_eb81c31c59b4_40 e :=
  met_iff check_eb81c31c59b4_40 e
example : tests check_eb81c31c59b4_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第十七条（节选）　市、县（市）区精神文明建设工作机构和有关单位应当积极开展文明行为宣传教育活动，
办理程度核对
-/
def check_043e2d3e4340_17 : Rule := ⟨"市、县（市）区精神文明建设工作机构和有关单位", .quality, "积极", "开展文明行为宣传教育活动"⟩
theorem rule_043e2d3e4340_17 (e : Evidence) :
    review check_043e2d3e4340_17 e = .met ↔ fulfilled check_043e2d3e4340_17 e :=
  met_iff check_043e2d3e4340_17 e
example : tests check_043e2d3e4340_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第十二条（节选）　市、县（市）旅游管理部门应当积极发展与周边地区和旅游城市间的区域合作，
办理程度核对
-/
def check_ef06595ad1cd_12 : Rule := ⟨"市、县（市）旅游管理部门", .quality, "积极", "发展与周边地区和旅游城市间的区域合作"⟩
theorem rule_ef06595ad1cd_12 (e : Evidence) :
    review check_ef06595ad1cd_12 e = .met ↔ fulfilled check_ef06595ad1cd_12 e :=
  met_iff check_ef06595ad1cd_12 e
example : tests check_ef06595ad1cd_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第二十六条（节选）　旅游景区、景点应当按照规划和审批的内容进行新建、改建、扩建，
行动与明示依据核对
-/
def check_ef06595ad1cd_26 : Rule := ⟨"旅游景区、景点", .reference, "按照规划和审批的内容", "进行新建、改建、扩建"⟩
theorem rule_ef06595ad1cd_26 (e : Evidence) :
    review check_ef06595ad1cd_26 e = .met ↔ fulfilled check_ef06595ad1cd_26 e :=
  met_iff check_ef06595ad1cd_26 e
example : tests check_ef06595ad1cd_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第三十七条（节选）　导游人员必须按照相关规范提供服务。
行动与明示依据核对
-/
def check_ef06595ad1cd_37 : Rule := ⟨"导游人员", .reference, "按照相关规范", "提供服务"⟩
theorem rule_ef06595ad1cd_37 (e : Evidence) :
    review check_ef06595ad1cd_37 e = .met ↔ fulfilled check_ef06595ad1cd_37 e :=
  met_iff check_ef06595ad1cd_37 e
example : tests check_ef06595ad1cd_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第十四条（节选）　殡仪服务收费应当严格执行物价部门的有关规定。
办理程度核对
-/
def check_2db5647f2741_14 : Rule := ⟨"殡仪服务收费", .quality, "严格", "执行物价部门的有关规定"⟩
theorem rule_2db5647f2741_14 (e : Evidence) :
    review check_2db5647f2741_14 e = .met ↔ fulfilled check_2db5647f2741_14 e :=
  met_iff check_2db5647f2741_14 e
example : tests check_2db5647f2741_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第二十二条（节选）　在市、县（市）、区人民政府的领导和协调下，气象主管机构及有关部门应当适时组织开展人工增雨、人工防雹、人工防霜等人工影响天气作业，
行动时效性核对
-/
def check_bc61d3ffe012_22 : Rule := ⟨"在市、县（市）、区人民政府的领导和协调下，气象主管机构及有关部门", .timing, "适时", "组织开展人工增雨、人工防雹、人工防霜等人工影响天气作业"⟩
theorem rule_bc61d3ffe012_22 (e : Evidence) :
    review check_bc61d3ffe012_22 e = .met ↔ fulfilled check_bc61d3ffe012_22 e :=
  met_iff check_bc61d3ffe012_22 e
example : tests check_bc61d3ffe012_22 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第三十二条（节选）　防雷装置的产权单位或委托管理单位应当按规定接受检测。
行动与明示依据核对
-/
def check_bc61d3ffe012_32 : Rule := ⟨"防雷装置的产权单位或委托管理单位", .reference, "按规定", "接受检测"⟩
theorem rule_bc61d3ffe012_32 (e : Evidence) :
    review check_bc61d3ffe012_32 e = .met ↔ fulfilled check_bc61d3ffe012_32 e :=
  met_iff check_bc61d3ffe012_32 e
example : tests check_bc61d3ffe012_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市烟草专卖管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
原文节选
第五条（节选）　从事烟草专卖品生产、经营活动的单位和个人，必须依法申请并取得相应的烟草专卖许可证。
行动合法性核对
-/
def check_6625d9a90b9b_5 : Rule := ⟨"从事烟草专卖品生产、经营活动的单位和个人，", .lawful, "依法", "申请并取得相应的烟草专卖许可证"⟩
theorem rule_6625d9a90b9b_5 (e : Evidence) :
    review check_6625d9a90b9b_5 e = .met ↔ fulfilled check_6625d9a90b9b_5 e :=
  met_iff check_6625d9a90b9b_5 e
example : tests check_6625d9a90b9b_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第五十二条（节选）　曾实施物业管理的，物业行政主管部门选聘的物业服务企业必须按原物业服务内容和标准提供物业服务，
行动与明示依据核对
-/
def check_eb7a7c354e0f_52 : Rule := ⟨"曾实施物业管理的，物业行政主管部门选聘的物业服务企业", .reference, "按原物业服务内容和标准", "提供物业服务"⟩
theorem rule_eb7a7c354e0f_52 (e : Evidence) :
    review check_eb7a7c354e0f_52 e = .met ↔ fulfilled check_eb7a7c354e0f_52 e :=
  met_iff check_eb7a7c354e0f_52 e
example : tests check_eb7a7c354e0f_52 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第十条（节选）　科协应当依法开展国内、国外民间的科学技术合作与交流，
行动合法性核对
-/
def check_5f03ad9ae78d_10 : Rule := ⟨"科协", .lawful, "依法", "开展国内、国外民间的科学技术合作与交流"⟩
theorem rule_5f03ad9ae78d_10 (e : Evidence) :
    review check_5f03ad9ae78d_10 e = .met ↔ fulfilled check_5f03ad9ae78d_10 e :=
  met_iff check_5f03ad9ae78d_10 e
example : tests check_5f03ad9ae78d_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第四十七条（节选）　对在科学技术进步活动中做出突出贡献的组织和个人，应当按国家和省有关规定予以奖励。
行动与明示依据核对
-/
def check_86bf61c1e355_47 : Rule := ⟨"对在科学技术进步活动中做出突出贡献的组织和个人，", .reference, "按国家和省有关规定", "予以奖励"⟩
theorem rule_86bf61c1e355_47 (e : Evidence) :
    review check_86bf61c1e355_47 e = .met ↔ fulfilled check_86bf61c1e355_47 e :=
  met_iff check_86bf61c1e355_47 e
example : tests check_86bf61c1e355_47 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
