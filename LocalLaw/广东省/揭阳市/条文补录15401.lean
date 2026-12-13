import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第十八条（节选）　城市建成区内的裸露土地，按照下列规定确定责任人进行绿化，不具备绿化条件的，应当实施覆盖或者硬化：（一）单位范围内的，由所在单位负责；（二）居住区内的，由物业服务企业负责；没有物业服务企业的，由其管理单位或者所在地乡镇人民政府、街道办事处负责；（三）市政道路、公共绿地、河道范围内的，由产权管理单位负责；（四）储备土地的，由土地储备管理机构负责；（五）空闲土地的，由土地使用权人负责；（六）其他区域的，由所在地乡镇人民政府、街道办事处负责。
连续编号分项核对·列举事项的分项归属
-/
def check_0657ce3964f6_18 : Rule :=
  ⟨"城市建成区内的裸露土地，按照下列规定确定责任人进行绿化，不具备绿化条件的，应当实施覆盖或者硬化：", .candidate, ["单位范围内的，由所在单位负责", "居住区内的，由物业服务企业负责；没有物业服务企业的，由其管理单位或者所在地乡镇人民政府、街道办事处负责", "市政道路、公共绿地、河道范围内的，由产权管理单位负责", "储备土地的，由土地储备管理机构负责", "空闲土地的，由土地使用权人负责", "其他区域的，由所在地乡镇人民政府、街道办事处负责"]⟩
theorem rule_0657ce3964f6_18 (e : Evidence) :
    confirmed check_0657ce3964f6_18 e = true ↔ e.sameCase = true ∧ e.common check_0657ce3964f6_18.head = .yes ∧
      (∃ s ∈ check_0657ce3964f6_18.items, matched check_0657ce3964f6_18 e s = true) ∧
      (requiresAll check_0657ce3964f6_18.mode = true → ∀ s ∈ check_0657ce3964f6_18.items, accounted check_0657ce3964f6_18 e s = true) :=
  confirmed_iff check_0657ce3964f6_18 e
set_option maxRecDepth 4096 in
example : tests check_0657ce3964f6_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第六条（节选）　在重点流域水环境保护工作中，县级以上人民政府下列部门履行相应职责：（一）水行政主管部门负责水资源开发利用、河道整治、河道采砂、水量调度的监督管理等工作；（二）住房和城乡建设主管部门负责城镇污水集中处理设施及配套管网的建设与管理、排入城镇排水管网污水排放口的设置许可与监督管理，以及落实城市黑臭水体治理和农村雨污分流工程建设等工作；（三）林业主管部门负责生态公益林等森林资源的保护与管理工作；（四）发展改革、工业和信息化、教育、司法、财政、自然资源、交通运输、海事、农业农村、卫生健康、市场监督管理、城市管理和综合执法等部门，按照法律、法规以及本级人民政府确定的职责，协同开展重点流域水环境保护的相关工作。
连续编号分项核对·列举事项的分项归属
-/
def check_ff3fc6fe5f77_6 : Rule :=
  ⟨"在重点流域水环境保护工作中，县级以上人民政府下列部门履行相应职责：", .candidate, ["水行政主管部门负责水资源开发利用、河道整治、河道采砂、水量调度的监督管理等工作", "住房和城乡建设主管部门负责城镇污水集中处理设施及配套管网的建设与管理、排入城镇排水管网污水排放口的设置许可与监督管理，以及落实城市黑臭水体治理和农村雨污分流工程建设等工作", "林业主管部门负责生态公益林等森林资源的保护与管理工作", "发展改革、工业和信息化、教育、司法、财政、自然资源、交通运输、海事、农业农村、卫生健康、市场监督管理、城市管理和综合执法等部门，按照法律、法规以及本级人民政府确定的职责，协同开展重点流域水环境保护的相关工作"]⟩
theorem rule_ff3fc6fe5f77_6 (e : Evidence) :
    confirmed check_ff3fc6fe5f77_6 e = true ↔ e.sameCase = true ∧ e.common check_ff3fc6fe5f77_6.head = .yes ∧
      (∃ s ∈ check_ff3fc6fe5f77_6.items, matched check_ff3fc6fe5f77_6 e s = true) ∧
      (requiresAll check_ff3fc6fe5f77_6.mode = true → ∀ s ∈ check_ff3fc6fe5f77_6.items, accounted check_ff3fc6fe5f77_6 e s = true) :=
  confirmed_iff check_ff3fc6fe5f77_6 e
set_option maxRecDepth 4096 in
example : tests check_ff3fc6fe5f77_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
