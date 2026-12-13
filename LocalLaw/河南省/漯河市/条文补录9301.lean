import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第十七条（节选）　修改专项规划、控制性详细规划，组织编制机关按照下列程序进行：（一）组织专家对修改的必要性和可行性进行论证；（二）在本地的主要媒体上公示或者采用其他形式征求利害关系人意见，必要时应当组织听证；（三）依法提出修改建议并附论证、公示等相关材料，报原审批机关审查同意；（四）组织编制修改方案。
按项核对办理规定
-/
def check_a828623c4362_17 : Rule :=
  ⟨"修改专项规划、控制性详细规划，组织编制机关按照下列程序进行：", .standard, ["组织专家对修改的必要性和可行性进行论证", "在本地的主要媒体上公示或者采用其他形式征求利害关系人意见，必要时应当组织听证", "依法提出修改建议并附论证、公示等相关材料，报原审批机关审查同意", "组织编制修改方案"]⟩
theorem rule_a828623c4362_17 (i : Nat) (e : Evidence) :
    review check_a828623c4362_17 i e = positive check_a828623c4362_17.mode ↔
    e.scope check_a828623c4362_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a828623c4362_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a828623c4362_17 i e
example : tests check_a828623c4362_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第三十二条（节选）　建设用地规划许可证确需变更的，建设单位或者个人应当持下列材料向市、县人民政府城乡规划主管部门申请变更建设用地规划许可证：（一）建设用地规划许可变更申请书；（二）原建设用地规划许可证；（三）变更证明文件；（四）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_a828623c4362_32 : Rule :=
  ⟨"建设用地规划许可证确需变更的，建设单位或者个人应当持下列材料向市、县人民政府城乡规划主管部门申请变更建设用地规划许可证：", .duty, ["建设用地规划许可变更申请书", "原建设用地规划许可证", "变更证明文件", "法律、法规规定的其他材料"]⟩
theorem rule_a828623c4362_32 (i : Nat) (e : Evidence) :
    review check_a828623c4362_32 i e = positive check_a828623c4362_32.mode ↔
    e.scope check_a828623c4362_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a828623c4362_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a828623c4362_32 i e
example : tests check_a828623c4362_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第二十六条（节选）　生活垃圾按照下列规定分类处理，防止造成次生污染和二次污染：（一）可回收物由再生资源回收利用单位进行回收利用；（二）有害垃圾按照相关法律、法规规定进行无害化处置；（三）厨余垃圾由具备相应资质的单位进行资源化、无害化处理；（四）其他垃圾由生活垃圾处理单位采取焚烧等方式进行无害化处理。
按项核对办理规定
-/
def check_7c1199979800_26 : Rule :=
  ⟨"生活垃圾按照下列规定分类处理，防止造成次生污染和二次污染：", .standard, ["可回收物由再生资源回收利用单位进行回收利用", "有害垃圾按照相关法律、法规规定进行无害化处置", "厨余垃圾由具备相应资质的单位进行资源化、无害化处理", "其他垃圾由生活垃圾处理单位采取焚烧等方式进行无害化处理"]⟩
theorem rule_7c1199979800_26 (i : Nat) (e : Evidence) :
    review check_7c1199979800_26 i e = positive check_7c1199979800_26.mode ↔
    e.scope check_7c1199979800_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c1199979800_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7c1199979800_26 i e
example : tests check_7c1199979800_26 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第十五条（节选）　市政公共设施、园林绿化、公路（水路、铁路）和管线工程施工除执行本条例第十三条规定之外，还应当根据施工作业方式采取以下措施：（一）实施路面挖掘、切割、破碎等作业时，采取洒水、喷雾等方式抑尘；（二）对回填后的沟槽，采取覆盖或者洒水方式抑尘；（三）清扫施工现场时，采取洒水、喷雾、冲洗等方式抑尘；（四）因工程技术标准要求，确需晾晒土方的，可以在一定区域内晾晒，晾晒完成后或者在晾晒期间遇到四级以上大风等恶劣天气时，应当及时收拢覆盖。
按项核对办理要求
-/
def check_da13e6aa35ea_15 : Rule :=
  ⟨"市政公共设施、园林绿化、公路（水路、铁路）和管线工程施工除执行本条例第十三条规定之外，还应当根据施工作业方式采取以下措施：", .duty, ["实施路面挖掘、切割、破碎等作业时，采取洒水、喷雾等方式抑尘", "对回填后的沟槽，采取覆盖或者洒水方式抑尘", "清扫施工现场时，采取洒水、喷雾、冲洗等方式抑尘", "因工程技术标准要求，确需晾晒土方的，可以在一定区域内晾晒，晾晒完成后或者在晾晒期间遇到四级以上大风等恶劣天气时，应当及时收拢覆盖"]⟩
theorem rule_da13e6aa35ea_15 (i : Nat) (e : Evidence) :
    review check_da13e6aa35ea_15 i e = positive check_da13e6aa35ea_15.mode ↔
    e.scope check_da13e6aa35ea_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_da13e6aa35ea_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_da13e6aa35ea_15 i e
example : tests check_da13e6aa35ea_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第二十二条（节选）　倡导下列行为：（一）培育和传承良好家风，家庭成员相互尊重，和睦相处，孝老爱亲，勤俭持家；（二）邻里守望，友善待人，宽容礼让，互帮互助；（三）移风易俗，婚事简办，厚养薄葬，文明祭祀；（四）理性消费，文明就餐，不得酗酒，厉行节约；（五）低碳出行，节约资源。
按项核对政策支持
-/
def check_85561b286fe0_22 : Rule :=
  ⟨"倡导下列行为：", .support, ["培育和传承良好家风，家庭成员相互尊重，和睦相处，孝老爱亲，勤俭持家", "邻里守望，友善待人，宽容礼让，互帮互助", "移风易俗，婚事简办，厚养薄葬，文明祭祀", "理性消费，文明就餐，不得酗酒，厉行节约", "低碳出行，节约资源"]⟩
theorem rule_85561b286fe0_22 (i : Nat) (e : Evidence) :
    review check_85561b286fe0_22 i e = positive check_85561b286fe0_22.mode ↔
    e.scope check_85561b286fe0_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_85561b286fe0_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_85561b286fe0_22 i e
example : tests check_85561b286fe0_22 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第二十二条（节选）　在风景区内进行下列活动，应当依照有关法律、法规的规定办理审批手续：（一）设置、张贴商业广告；（二）举办商业促销、大型游乐活动；（三）改变水资源、水环境自然状态；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_0db1a9cfba58_22 : Rule :=
  ⟨"在风景区内进行下列活动，应当依照有关法律、法规的规定办理审批手续：", .duty, ["设置、张贴商业广告", "举办商业促销、大型游乐活动", "改变水资源、水环境自然状态", "其他影响生态和景观的活动"]⟩
theorem rule_0db1a9cfba58_22 (i : Nat) (e : Evidence) :
    review check_0db1a9cfba58_22 i e = positive check_0db1a9cfba58_22.mode ↔
    e.scope check_0db1a9cfba58_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0db1a9cfba58_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0db1a9cfba58_22 i e
example : tests check_0db1a9cfba58_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
