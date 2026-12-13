import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第十七条（节选）　开办者应当按照下列规定，履行环境卫生管理义务：（一）在固定地点配备垃圾分类收集容器，对垃圾日产日清；（二）配备专（兼）职保洁人员，保持农贸市场环境整洁卫生；（三）维护、疏通场内排水管道，清掏雨污水窨井以及预处理设施，保障排水设施通畅，做好清污分流，防止污水外溢；（四）经营海鲜等水产品的摊台应当设置排水设施，设有鱼鳞等废弃物围挡，配置废弃物隔渣过滤设备，废弃物要使用密闭收纳容器收集；（五）法律、法规规定的其他义务。
按项核对办理要求
-/
def check_9e8259f8f749_17 : Rule :=
  ⟨"开办者应当按照下列规定，履行环境卫生管理义务：", .duty, ["在固定地点配备垃圾分类收集容器，对垃圾日产日清", "配备专（兼）职保洁人员，保持农贸市场环境整洁卫生", "维护、疏通场内排水管道，清掏雨污水窨井以及预处理设施，保障排水设施通畅，做好清污分流，防止污水外溢", "经营海鲜等水产品的摊台应当设置排水设施，设有鱼鳞等废弃物围挡，配置废弃物隔渣过滤设备，废弃物要使用密闭收纳容器收集", "法律、法规规定的其他义务"]⟩
theorem rule_9e8259f8f749_17 (i : Nat) (e : Evidence) :
    review check_9e8259f8f749_17 i e = positive check_9e8259f8f749_17.mode ↔
    e.scope check_9e8259f8f749_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e8259f8f749_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9e8259f8f749_17 i e
example : tests check_9e8259f8f749_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第三十一条（节选）　鼓励、支持公民、法人和其他组织在历史文化街区保护范围内开展下列活动：（一）设立博物馆、陈列馆、纪念馆；（二）开展民间艺术表演活动；（三）设置非物质文化遗产代表性传承人工作室、传习所等；（四）制作、经营传统手工艺品；（五）开办、经营文化客栈、民俗客栈、特色餐饮；（六）制作、销售旅游纪念品、传统特色产品；（七）其他保护性利用活动。
按项核对政策支持
-/
def check_c2d1111a3d47_31 : Rule :=
  ⟨"鼓励、支持公民、法人和其他组织在历史文化街区保护范围内开展下列活动：", .support, ["设立博物馆、陈列馆、纪念馆", "开展民间艺术表演活动", "设置非物质文化遗产代表性传承人工作室、传习所等", "制作、经营传统手工艺品", "开办、经营文化客栈、民俗客栈、特色餐饮", "制作、销售旅游纪念品、传统特色产品", "其他保护性利用活动"]⟩
theorem rule_c2d1111a3d47_31 (i : Nat) (e : Evidence) :
    review check_c2d1111a3d47_31 i e = positive check_c2d1111a3d47_31.mode ↔
    e.scope check_c2d1111a3d47_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c2d1111a3d47_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c2d1111a3d47_31 i e
example : tests check_c2d1111a3d47_31 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第十七条（节选）　在农村饮水工程管理范围内，除遵守本条例第十六条的规定外，还禁止下列行为：（一）擅自挖坑、打桩;（二）擅自搭建与农村饮水工程设施无关的构筑物;（三）堆填、碾压农村饮水工程主管道；（四）其他危害农村饮水工程设施的行为。
按项核对明列禁止
-/
def check_6f5d7de4f754_17 : Rule :=
  ⟨"在农村饮水工程管理范围内，除遵守本条例第十六条的规定外，还禁止下列行为：", .ban, ["擅自挖坑、打桩", "擅自搭建与农村饮水工程设施无关的构筑物", "堆填、碾压农村饮水工程主管道", "其他危害农村饮水工程设施的行为"]⟩
theorem rule_6f5d7de4f754_17 (i : Nat) (e : Evidence) :
    review check_6f5d7de4f754_17 i e = positive check_6f5d7de4f754_17.mode ↔
    e.scope check_6f5d7de4f754_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6f5d7de4f754_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6f5d7de4f754_17 i e
example : tests check_6f5d7de4f754_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
