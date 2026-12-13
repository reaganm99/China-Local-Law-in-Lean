import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《衡阳市城市道路挖掘施工管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019328725d3c7fcf
原文节选
第四条（节选）　市人民政府应当指定相关部门或者城区人民政府负责城市道路挖掘施工管理的督促和协调工作，具体负责下列事项：（一）督促挖掘施工单位或者个人按照批准的范围和期限施工；（二）协调解决城市道路挖掘施工中的突出问题；（三）加强与管线单位和挖掘路段所属乡镇人民政府或者街道办事处、村（居）民委员会的沟通，并指导做好有关宣传工作。
按项核对办理要求
-/
def check_29b665f23472_4 : Rule :=
  ⟨"市人民政府应当指定相关部门或者城区人民政府负责城市道路挖掘施工管理的督促和协调工作，具体负责下列事项：", .duty, ["督促挖掘施工单位或者个人按照批准的范围和期限施工", "协调解决城市道路挖掘施工中的突出问题", "加强与管线单位和挖掘路段所属乡镇人民政府或者街道办事处、村（居）民委员会的沟通，并指导做好有关宣传工作"]⟩
theorem rule_29b665f23472_4 (i : Nat) (e : Evidence) :
    review check_29b665f23472_4 i e = positive check_29b665f23472_4.mode ↔
    e.scope check_29b665f23472_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29b665f23472_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29b665f23472_4 i e
example : tests check_29b665f23472_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《衡阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3cd01aa79cb
原文节选
第八条（节选）　倡导下列文明行为：（一）在公共场所言行得体，不大声喧哗，衣着整洁，不穿着睡衣，不赤膊光膀，等候服务时依次排队，使用手机和其他电子设备时控制音量和声响，不影响他人；（二）尊老爱幼，邻里和睦，教育未成年人养成文明行为习惯，培育和弘扬良好家风；（三）在清明节、中元节等传统节日祭祀时，以献花、植树、清扫墓碑、网上祭奠等方式寄托哀思；（四）低碳生活，节约使用水、电、气等资源，减少难以降解物品和一次性生活用品使用；（五）厉行节约，适量点餐，践行“光盘行动”，使用公筷公勺；（六）在参加集会、观看演出和赛事时，按时到场，服从现场管理，保持现场整洁，有序退场；（七）在旅游时，保护环境，不乱扔垃圾，爱护文物古迹，尊重当地习俗；（八）在乘坐公共交通工具时，主动为老、弱、病、残、孕及怀抱婴幼儿乘客让座，并提供必要的帮助；（九）其他应当倡导的文明行为。
按项核对政策支持
-/
def check_5c08062ae83b_8 : Rule :=
  ⟨"倡导下列文明行为：", .support, ["在公共场所言行得体，不大声喧哗，衣着整洁，不穿着睡衣，不赤膊光膀，等候服务时依次排队，使用手机和其他电子设备时控制音量和声响，不影响他人", "尊老爱幼，邻里和睦，教育未成年人养成文明行为习惯，培育和弘扬良好家风", "在清明节、中元节等传统节日祭祀时，以献花、植树、清扫墓碑、网上祭奠等方式寄托哀思", "低碳生活，节约使用水、电、气等资源，减少难以降解物品和一次性生活用品使用", "厉行节约，适量点餐，践行“光盘行动”，使用公筷公勺", "在参加集会、观看演出和赛事时，按时到场，服从现场管理，保持现场整洁，有序退场", "在旅游时，保护环境，不乱扔垃圾，爱护文物古迹，尊重当地习俗", "在乘坐公共交通工具时，主动为老、弱、病、残、孕及怀抱婴幼儿乘客让座，并提供必要的帮助", "其他应当倡导的文明行为"]⟩
theorem rule_5c08062ae83b_8 (i : Nat) (e : Evidence) :
    review check_5c08062ae83b_8 i e = positive check_5c08062ae83b_8.mode ↔
    e.scope check_5c08062ae83b_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c08062ae83b_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c08062ae83b_8 i e
example : tests check_5c08062ae83b_8 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
