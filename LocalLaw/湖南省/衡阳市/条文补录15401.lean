import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第十一条（节选）　符合下列条件之一且未被确定为不可移动文物的建（构）筑物，可以认定为历史建筑：（一）建筑样式、结构、材料、施工工艺或者工程技术具有建筑艺术特色或者科学研究价值的；（二）反映衡阳历史文化和民俗传统，具有时代特征和地域特色的；（三）在衡阳经济社会发展史上具有一定代表性或者典型性的；（四）与重大历史事件或者历史名人有关的；（五）其他具有历史、科学、艺术、社会价值的。
连续编号分项核对·择一事由的触发
-/
def check_691de0cbc7a1_11 : Rule :=
  ⟨"符合下列条件之一且未被确定为不可移动文物的建（构）筑物，可以认定为历史建筑：", .reason, ["建筑样式、结构、材料、施工工艺或者工程技术具有建筑艺术特色或者科学研究价值的", "反映衡阳历史文化和民俗传统，具有时代特征和地域特色的", "在衡阳经济社会发展史上具有一定代表性或者典型性的", "与重大历史事件或者历史名人有关的", "其他具有历史、科学、艺术、社会价值的"]⟩
theorem rule_691de0cbc7a1_11 (e : Evidence) :
    confirmed check_691de0cbc7a1_11 e = true ↔ e.sameCase = true ∧ e.common check_691de0cbc7a1_11.head = .yes ∧
      (∃ s ∈ check_691de0cbc7a1_11.items, matched check_691de0cbc7a1_11 e s = true) ∧
      (requiresAll check_691de0cbc7a1_11.mode = true → ∀ s ∈ check_691de0cbc7a1_11.items, accounted check_691de0cbc7a1_11 e s = true) :=
  confirmed_iff check_691de0cbc7a1_11 e
set_option maxRecDepth 4096 in
example : tests check_691de0cbc7a1_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第十条（节选）　市容环境卫生责任区和责任人依照下列规定确定：（一）城市道路、桥梁、街巷、地下通道、公共厕所、公交站点、人行天桥、广场、城市公共绿地、江河水域及沿岸风光带等公共区域，由城市管理部门负责;（二）实行物业管理的住宅区，由物业服务合同约定的责任人负责;未实行物业管理的住宅区，由社区居民委员会、村民委员会负责；（三）商场、超市、集贸市场、宾馆、饭店、报刊亭、会展场馆、公园、人工湖等场所，以及机场、车站、码头、停车场、公路、铁路等区域，由经营者或者管理者负责;（四）机关、团体、企事业单位等所管理的区域，由本单位负责;（五）已明确土地使用权的待建土地由土地使用权人或者管理者负责；施工工地由施工单位负责，不能确定施工单位的，由建设单位负责;责任区或者责任人不明确的，由市、县(市、区)城市管理部门会同所在乡（镇）人民政府、街道办事处确定;责任区跨行政区域的，由共同的上一级城市管理部门确定。
连续编号分项核对·列举事项的分项归属
-/
def check_756c57fa6d76_10 : Rule :=
  ⟨"市容环境卫生责任区和责任人依照下列规定确定：", .candidate, ["城市道路、桥梁、街巷、地下通道、公共厕所、公交站点、人行天桥、广场、城市公共绿地、江河水域及沿岸风光带等公共区域，由城市管理部门负责", "实行物业管理的住宅区，由物业服务合同约定的责任人负责;未实行物业管理的住宅区，由社区居民委员会、村民委员会负责", "商场、超市、集贸市场、宾馆、饭店、报刊亭、会展场馆、公园、人工湖等场所，以及机场、车站、码头、停车场、公路、铁路等区域，由经营者或者管理者负责", "机关、团体、企事业单位等所管理的区域，由本单位负责", "已明确土地使用权的待建土地由土地使用权人或者管理者负责；施工工地由施工单位负责，不能确定施工单位的，由建设单位负责;责任区或者责任人不明确的，由市、县(市、区)城市管理部门会同所在乡（镇）人民政府、街道办事处确定;责任区跨行政区域的，由共同的上一级城市管理部门确定"]⟩
theorem rule_756c57fa6d76_10 (e : Evidence) :
    confirmed check_756c57fa6d76_10 e = true ↔ e.sameCase = true ∧ e.common check_756c57fa6d76_10.head = .yes ∧
      (∃ s ∈ check_756c57fa6d76_10.items, matched check_756c57fa6d76_10 e s = true) ∧
      (requiresAll check_756c57fa6d76_10.mode = true → ∀ s ∈ check_756c57fa6d76_10.items, accounted check_756c57fa6d76_10 e s = true) :=
  confirmed_iff check_756c57fa6d76_10 e
set_option maxRecDepth 4096 in
example : tests check_756c57fa6d76_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《衡阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a28c8797ca3
原文节选
第十六条（节选）　城区内的裸露土地，按照下列规定确定防治责任人进行绿化，不具备绿化条件的，应当实施覆盖或者硬化：（一）单位范围内的，由所在单位负责；（二）居住区内的，由物业服务企业负责；没有物业服务企业的，由其管理单位或者所在地乡（镇）人民政府、街道办事处负责；（三）市政道路、公共绿地、河道范围内的，由产权管理单位负责；（四）储备土地的，由土地储备机构负责；（五）空闲土地的，由土地使用权人或者管理人负责；（六）其他区域的，由所在地乡（镇）人民政府、街道办事处负责。
连续编号分项核对·列举事项的分项归属
-/
def check_0fa6217eeb6c_16 : Rule :=
  ⟨"城区内的裸露土地，按照下列规定确定防治责任人进行绿化，不具备绿化条件的，应当实施覆盖或者硬化：", .candidate, ["单位范围内的，由所在单位负责", "居住区内的，由物业服务企业负责；没有物业服务企业的，由其管理单位或者所在地乡（镇）人民政府、街道办事处负责", "市政道路、公共绿地、河道范围内的，由产权管理单位负责", "储备土地的，由土地储备机构负责", "空闲土地的，由土地使用权人或者管理人负责", "其他区域的，由所在地乡（镇）人民政府、街道办事处负责"]⟩
theorem rule_0fa6217eeb6c_16 (e : Evidence) :
    confirmed check_0fa6217eeb6c_16 e = true ↔ e.sameCase = true ∧ e.common check_0fa6217eeb6c_16.head = .yes ∧
      (∃ s ∈ check_0fa6217eeb6c_16.items, matched check_0fa6217eeb6c_16 e s = true) ∧
      (requiresAll check_0fa6217eeb6c_16.mode = true → ∀ s ∈ check_0fa6217eeb6c_16.items, accounted check_0fa6217eeb6c_16 e s = true) :=
  confirmed_iff check_0fa6217eeb6c_16 e
set_option maxRecDepth 4096 in
example : tests check_0fa6217eeb6c_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
