import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第十三条（节选）　房屋具有下列情形需要继续使用的，房屋使用安全责任人应当委托房屋安全鉴定机构（含具有相应资质等级的勘察、设计单位）进行房屋安全鉴定：（一）房屋明显倾斜、变形、不均匀沉降，或者房屋屋盖、楼盖、支撑、基础等建筑主体或者梁、柱、楼板、承重墙体等承重结构发生明显结构裂缝、腐蚀变形；（二）房屋超过设计使用年限；（三）建筑用途或者使用环境改变前；（四）法律、法规规定的需要鉴定的其他情形。
按项核对办理要求
-/
def check_c2db54eb4bf2_13 : Rule :=
  ⟨"房屋具有下列情形需要继续使用的，房屋使用安全责任人应当委托房屋安全鉴定机构（含具有相应资质等级的勘察、设计单位）进行房屋安全鉴定：", .duty, ["房屋明显倾斜、变形、不均匀沉降，或者房屋屋盖、楼盖、支撑、基础等建筑主体或者梁、柱、楼板、承重墙体等承重结构发生明显结构裂缝、腐蚀变形", "房屋超过设计使用年限", "建筑用途或者使用环境改变前", "法律、法规规定的需要鉴定的其他情形"]⟩
theorem rule_c2db54eb4bf2_13 (i : Nat) (e : Evidence) :
    review check_c2db54eb4bf2_13 i e = positive check_c2db54eb4bf2_13.mode ↔
    e.scope check_c2db54eb4bf2_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c2db54eb4bf2_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c2db54eb4bf2_13 i e
example : tests check_c2db54eb4bf2_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第九条（节选）　倡导下列文明行为：（一）遵守礼仪，言行举止文明；（二）文明出行，安全礼让；（三）文明旅游，注重自身形象；（四）文明经商，诚实守信；（五）文明上网，抵制谣言和不良信息；（六）文明用餐，拒绝浪费；（七）文明就医，建立和谐医患关系；（八）文明祭祀，厚养薄葬；（九）文明节庆，破除陋习；（十）其他应当倡导的文明行为。
按项核对政策支持
-/
def check_aa450d498e0e_9 : Rule :=
  ⟨"倡导下列文明行为：", .support, ["遵守礼仪，言行举止文明", "文明出行，安全礼让", "文明旅游，注重自身形象", "文明经商，诚实守信", "文明上网，抵制谣言和不良信息", "文明用餐，拒绝浪费", "文明就医，建立和谐医患关系", "文明祭祀，厚养薄葬", "文明节庆，破除陋习", "其他应当倡导的文明行为"]⟩
theorem rule_aa450d498e0e_9 (i : Nat) (e : Evidence) :
    review check_aa450d498e0e_9 i e = positive check_aa450d498e0e_9.mode ↔
    e.scope check_aa450d498e0e_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aa450d498e0e_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_aa450d498e0e_9 i e
example : tests check_aa450d498e0e_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第十八条（节选）　海绵城市设施的运营维护责任主体按照下列规定确定：（一）城市道路广场、公园绿地、排水防涝设施、城市水系等市政基础设施项目的海绵城市设施，由相关主管部门或者其委托的单位负责运营维护；（二）公共建筑、住宅小区、工业厂区等项目的海绵城市设施，由所有权人或者其委托的单位负责运营维护；（三）通过政府和社会资本合作、政府购买服务等模式建设的海绵城市设施，按照合同约定运营维护；（四）其他海绵城市设施，由所有权人或者其委托的单位运营维护。
按项核对办理规定
-/
def check_20a3838f59d5_18 : Rule :=
  ⟨"海绵城市设施的运营维护责任主体按照下列规定确定：", .standard, ["城市道路广场、公园绿地、排水防涝设施、城市水系等市政基础设施项目的海绵城市设施，由相关主管部门或者其委托的单位负责运营维护", "公共建筑、住宅小区、工业厂区等项目的海绵城市设施，由所有权人或者其委托的单位负责运营维护", "通过政府和社会资本合作、政府购买服务等模式建设的海绵城市设施，按照合同约定运营维护", "其他海绵城市设施，由所有权人或者其委托的单位运营维护"]⟩
theorem rule_20a3838f59d5_18 (i : Nat) (e : Evidence) :
    review check_20a3838f59d5_18 i e = positive check_20a3838f59d5_18.mode ↔
    e.scope check_20a3838f59d5_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_20a3838f59d5_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_20a3838f59d5_18 i e
example : tests check_20a3838f59d5_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第十三条（节选）　电梯使用单位按照下列规则确定：（一）电梯安装后，建设单位未将配有电梯的建筑物出售或者虽出售但尚未交付购买人的，建设单位为电梯使用单位；（二）委托物业服务企业或者其他管理人管理的电梯，受委托方为电梯使用单位；（三）未委托他人管理的电梯，只有一个所有权人的，该所有权人为电梯使用单位；（四）未委托他人管理的电梯，有多个所有权人的，共有人或者实际管理人为电梯使用单位；（五）配有电梯的建筑物用于出租的，出租单位为电梯使用单位。
按项核对办理规定
-/
def check_6ff06faa899d_13 : Rule :=
  ⟨"电梯使用单位按照下列规则确定：", .standard, ["电梯安装后，建设单位未将配有电梯的建筑物出售或者虽出售但尚未交付购买人的，建设单位为电梯使用单位", "委托物业服务企业或者其他管理人管理的电梯，受委托方为电梯使用单位", "未委托他人管理的电梯，只有一个所有权人的，该所有权人为电梯使用单位", "未委托他人管理的电梯，有多个所有权人的，共有人或者实际管理人为电梯使用单位", "配有电梯的建筑物用于出租的，出租单位为电梯使用单位"]⟩
theorem rule_6ff06faa899d_13 (i : Nat) (e : Evidence) :
    review check_6ff06faa899d_13 i e = positive check_6ff06faa899d_13.mode ↔
    e.scope check_6ff06faa899d_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ff06faa899d_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6ff06faa899d_13 i e
example : tests check_6ff06faa899d_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
