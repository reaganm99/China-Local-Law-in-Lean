import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第三十八条（节选）　本条例下列用语的含义为：（一）中小学校，是指全日制的小学、初级中学、高级中学、特殊教育学校和各类中等职业学校等教育机构；（二）学生，是指在本条第一项所列学校中就读的受教育者；（三）学校举办者，是指举办学校的行业主管部门和民办学校的出资人；（四）教育教学活动期间，是指在校内教育教学活动期间和学生在校住宿期间，以及学校组织安排社会实践、校外活动期间；（五）重大伤害事故，是指发生学生死亡一人以上，或者重伤二人以上，以及三人以上群体性的受伤害事件。
连续编号分项核对·列举事项的分项归属
-/
def check_328fb01f80c8_38 : Rule :=
  ⟨"本条例下列用语的含义为：", .candidate, ["中小学校，是指全日制的小学、初级中学、高级中学、特殊教育学校和各类中等职业学校等教育机构", "学生，是指在本条第一项所列学校中就读的受教育者", "学校举办者，是指举办学校的行业主管部门和民办学校的出资人", "教育教学活动期间，是指在校内教育教学活动期间和学生在校住宿期间，以及学校组织安排社会实践、校外活动期间", "重大伤害事故，是指发生学生死亡一人以上，或者重伤二人以上，以及三人以上群体性的受伤害事件"]⟩
theorem rule_328fb01f80c8_38 (e : Evidence) :
    confirmed check_328fb01f80c8_38 e = true ↔ e.sameCase = true ∧ e.common check_328fb01f80c8_38.head = .yes ∧
      (∃ s ∈ check_328fb01f80c8_38.items, matched check_328fb01f80c8_38 e s = true) ∧
      (requiresAll check_328fb01f80c8_38.mode = true → ∀ s ∈ check_328fb01f80c8_38.items, accounted check_328fb01f80c8_38 e s = true) :=
  confirmed_iff check_328fb01f80c8_38 e
set_option maxRecDepth 4096 in
example : tests check_328fb01f80c8_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第十九条（节选）　下列区域禁止从事开发建设：（一）行洪河道、集中式饮用水源保护区、森林湿地公园生态保育区和恢复重建区；（二）基本农田、风景区核心区、地质公园核心区、城市绿地；（三）地质灾害易发区、矿产采空区；（四）文物保护单位保护范围内；（五）区域性市政走廊用地范围内；（六）市人民政府划定的其他禁止开发建设的区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_52f23aa4c87d_19 : Rule :=
  ⟨"下列区域禁止从事开发建设：", .prohibited, ["行洪河道、集中式饮用水源保护区、森林湿地公园生态保育区和恢复重建区", "基本农田、风景区核心区、地质公园核心区、城市绿地", "地质灾害易发区、矿产采空区", "文物保护单位保护范围内", "区域性市政走廊用地范围内", "市人民政府划定的其他禁止开发建设的区域"]⟩
theorem rule_52f23aa4c87d_19 (e : Evidence) :
    confirmed check_52f23aa4c87d_19 e = true ↔ e.sameCase = true ∧ e.common check_52f23aa4c87d_19.head = .yes ∧
      (∃ s ∈ check_52f23aa4c87d_19.items, matched check_52f23aa4c87d_19 e s = true) ∧
      (requiresAll check_52f23aa4c87d_19.mode = true → ∀ s ∈ check_52f23aa4c87d_19.items, accounted check_52f23aa4c87d_19 e s = true) :=
  confirmed_iff check_52f23aa4c87d_19 e
set_option maxRecDepth 4096 in
example : tests check_52f23aa4c87d_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第十八条（节选）　报刊亭、信息亭、售货亭、早餐亭等设施的设置应当经有关部门批准，并达到下列要求：（一）严格按照规划设置，在醒目位置悬挂证照，不得擅自改变用途、面积；（二）招牌、标志、照明灯光以及遮阳蓬等附属设施设置，符合有关规定和技术规范；（三）外观保持整洁、完好，周边环境卫生秩序良好；出现污损、毁坏等情况，及时清洗、修复或者更新。
连续编号分项核对·列举事项的分项归属
-/
def check_46977e581c83_18 : Rule :=
  ⟨"报刊亭、信息亭、售货亭、早餐亭等设施的设置应当经有关部门批准，并达到下列要求：", .candidate, ["严格按照规划设置，在醒目位置悬挂证照，不得擅自改变用途、面积", "招牌、标志、照明灯光以及遮阳蓬等附属设施设置，符合有关规定和技术规范", "外观保持整洁、完好，周边环境卫生秩序良好；出现污损、毁坏等情况，及时清洗、修复或者更新"]⟩
theorem rule_46977e581c83_18 (e : Evidence) :
    confirmed check_46977e581c83_18 e = true ↔ e.sameCase = true ∧ e.common check_46977e581c83_18.head = .yes ∧
      (∃ s ∈ check_46977e581c83_18.items, matched check_46977e581c83_18 e s = true) ∧
      (requiresAll check_46977e581c83_18.mode = true → ∀ s ∈ check_46977e581c83_18.items, accounted check_46977e581c83_18 e s = true) :=
  confirmed_iff check_46977e581c83_18 e
set_option maxRecDepth 4096 in
example : tests check_46977e581c83_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第二十四条（节选）　城市建成区内公共用地的裸露地面应当绿化，不具备绿化条件的，应当实施透水铺装，其责任人按照下列规定确定：（一）机关、团体、企业事业单位范围内的，由所在单位负责；（二）居住区范围内的，由物业服务企业负责；没有物业服务企业的，由所在地乡镇人民政府、街道办事处负责；（三）城市道路、铁路沿线、公共绿地、河道范围内的，由产权单位或者管理单位负责；（四）储备土地范围内的，由自然资源和规划管理部门负责；（五）待开发建设用地范围内的，由建设单位负责；（六）其他区域由所在地乡镇人民政府、街道办事处负责。
连续编号分项核对·列举事项的分项归属
-/
def check_a2f3a4273e43_24 : Rule :=
  ⟨"城市建成区内公共用地的裸露地面应当绿化，不具备绿化条件的，应当实施透水铺装，其责任人按照下列规定确定：", .candidate, ["机关、团体、企业事业单位范围内的，由所在单位负责", "居住区范围内的，由物业服务企业负责；没有物业服务企业的，由所在地乡镇人民政府、街道办事处负责", "城市道路、铁路沿线、公共绿地、河道范围内的，由产权单位或者管理单位负责", "储备土地范围内的，由自然资源和规划管理部门负责", "待开发建设用地范围内的，由建设单位负责", "其他区域由所在地乡镇人民政府、街道办事处负责"]⟩
theorem rule_a2f3a4273e43_24 (e : Evidence) :
    confirmed check_a2f3a4273e43_24 e = true ↔ e.sameCase = true ∧ e.common check_a2f3a4273e43_24.head = .yes ∧
      (∃ s ∈ check_a2f3a4273e43_24.items, matched check_a2f3a4273e43_24 e s = true) ∧
      (requiresAll check_a2f3a4273e43_24.mode = true → ∀ s ∈ check_a2f3a4273e43_24.items, accounted check_a2f3a4273e43_24 e s = true) :=
  confirmed_iff check_a2f3a4273e43_24 e
set_option maxRecDepth 4096 in
example : tests check_a2f3a4273e43_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
