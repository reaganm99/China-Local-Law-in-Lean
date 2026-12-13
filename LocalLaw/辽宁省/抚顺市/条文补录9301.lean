import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第四条（节选）　市人民代表大会及其常务委员会可以在城乡建设与管理、环境保护、历史文化保护等方面，对下列事项制定地方性法规：（一）为执行法律、行政法规、省地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的事项；（二）属于本行政区域的地方性事务需要制定地方性法规的事项。
按项核对地方立法事项
-/
def check_b5313527971d_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以在城乡建设与管理、环境保护、历史文化保护等方面，对下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规、省地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的事项", "属于本行政区域的地方性事务需要制定地方性法规的事项"]⟩
theorem rule_b5313527971d_4 (i : Nat) (e : Evidence) :
    review check_b5313527971d_4 i e = positive check_b5313527971d_4.mode ↔
    e.scope check_b5313527971d_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b5313527971d_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b5313527971d_4 i e
example : tests check_b5313527971d_4 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第三十八条（节选）　在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设，建设单位或者个人应当持以下材料向城乡规划主管部门申请办理乡村建设规划许可证：（一）建设项目相关部门审批、核准或者备案的文件；（二）标明拟建项目用地范围的规定比例尺地形图；（三）土地管理部门同意用地的预审意见；（四）建设工程设计方案；（五）有关村民委员会意见；（六）法律、法规规定的其他材料。
按项核对办理要求
-/
def check_65f26fa73389_38 : Rule :=
  ⟨"在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设，建设单位或者个人应当持以下材料向城乡规划主管部门申请办理乡村建设规划许可证：", .duty, ["建设项目相关部门审批、核准或者备案的文件", "标明拟建项目用地范围的规定比例尺地形图", "土地管理部门同意用地的预审意见", "建设工程设计方案", "有关村民委员会意见", "法律、法规规定的其他材料"]⟩
theorem rule_65f26fa73389_38 (i : Nat) (e : Evidence) :
    review check_65f26fa73389_38 i e = positive check_65f26fa73389_38.mode ↔
    e.scope check_65f26fa73389_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65f26fa73389_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_65f26fa73389_38 i e
example : tests check_65f26fa73389_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《抚顺市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
原文节选
第二十九条（节选）　下列建筑物、构筑物、场所应当设置景观灯饰：（一）城市标志性建筑物、构筑物；（二）城市主要街路两侧建筑物、构筑物；（三）大型公共设施、城市桥梁、河道码头、公共广场、绿化带、公园、大型花坛、河道城市段两岸以及夜间运行的游船；（四）城市景观灯饰规划确定的其他应当设置景观灯饰的区域或者建筑物、构筑物。
按项核对办理要求
-/
def check_f03b27fc5762_29 : Rule :=
  ⟨"下列建筑物、构筑物、场所应当设置景观灯饰：", .duty, ["城市标志性建筑物、构筑物", "城市主要街路两侧建筑物、构筑物", "大型公共设施、城市桥梁、河道码头、公共广场、绿化带、公园、大型花坛、河道城市段两岸以及夜间运行的游船", "城市景观灯饰规划确定的其他应当设置景观灯饰的区域或者建筑物、构筑物"]⟩
theorem rule_f03b27fc5762_29 (i : Nat) (e : Evidence) :
    review check_f03b27fc5762_29 i e = positive check_f03b27fc5762_29.mode ↔
    e.scope check_f03b27fc5762_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f03b27fc5762_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f03b27fc5762_29 i e
example : tests check_f03b27fc5762_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第十七条（节选）　清扫保洁按照下列规定分工负责：（一）城市道路及其两侧绿化带、广场、桥梁由环境卫生专业单位负责；（二）各单位门前按照区环境卫生行政管理部门划定的卫生责任区负责；（三）居住区内由街道办事处组织民办清扫队伍负责，已实行物业管理的由物业管理单位负责，未办理环境卫生移交手续的由产权单位负责；（四）城市公共绿地、交通始末站、公园、风景区、体育场、停车场等由管理单位负责；（五）集贸市场由开办单位负责，各种摊点由经营者负责；（六）国铁、电铁、公路沿线和城市河道由管理单位负责；（七）公共厕所由产权单位或者管理者负责。
按项核对办理规定
-/
def check_06e405dce61d_17 : Rule :=
  ⟨"清扫保洁按照下列规定分工负责：", .standard, ["城市道路及其两侧绿化带、广场、桥梁由环境卫生专业单位负责", "各单位门前按照区环境卫生行政管理部门划定的卫生责任区负责", "居住区内由街道办事处组织民办清扫队伍负责，已实行物业管理的由物业管理单位负责，未办理环境卫生移交手续的由产权单位负责", "城市公共绿地、交通始末站、公园、风景区、体育场、停车场等由管理单位负责", "集贸市场由开办单位负责，各种摊点由经营者负责", "国铁、电铁、公路沿线和城市河道由管理单位负责", "公共厕所由产权单位或者管理者负责"]⟩
theorem rule_06e405dce61d_17 (i : Nat) (e : Evidence) :
    review check_06e405dce61d_17 i e = positive check_06e405dce61d_17.mode ↔
    e.scope check_06e405dce61d_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_06e405dce61d_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_06e405dce61d_17 i e
example : tests check_06e405dce61d_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第十四条（节选）　城市树木所有权按照下列规定确认：（一）城市绿化管理部门和全民义务植树栽植的树木归国家所有；（二）单位在其用地范围内栽植的树木归本单位所有；（三）居住区内栽植的树木归产权单位或者小区物业管理委员会所有；（四）居民在依法取得土地使用权的庭院内栽植的树木归个人所有。
按项核对办理规定
-/
def check_f6ee7d367eff_14 : Rule :=
  ⟨"城市树木所有权按照下列规定确认：", .standard, ["城市绿化管理部门和全民义务植树栽植的树木归国家所有", "单位在其用地范围内栽植的树木归本单位所有", "居住区内栽植的树木归产权单位或者小区物业管理委员会所有", "居民在依法取得土地使用权的庭院内栽植的树木归个人所有"]⟩
theorem rule_f6ee7d367eff_14 (i : Nat) (e : Evidence) :
    review check_f6ee7d367eff_14 i e = positive check_f6ee7d367eff_14.mode ↔
    e.scope check_f6ee7d367eff_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f6ee7d367eff_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f6ee7d367eff_14 i e
example : tests check_f6ee7d367eff_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第十二条（节选）　街道办事处或者乡镇人民政府应当按照国家和省有关规定组建首次业主大会会议筹备组，并书面通知建设单位或者委托的物业服务人向其及时报送下列筹备首次业主大会所需的文件资料：（一）物业管理区域划分意见书；（二）房屋及建筑物面积清册；（三）业主名册；（四）建筑规划总平面图；（五）交付使用公共设施设备的证明；（六）物业管理用房配置证明；（七）其他有关的文件资料。
按项核对办理要求
-/
def check_59f22f234ef8_12 : Rule :=
  ⟨"街道办事处或者乡镇人民政府应当按照国家和省有关规定组建首次业主大会会议筹备组，并书面通知建设单位或者委托的物业服务人向其及时报送下列筹备首次业主大会所需的文件资料：", .duty, ["物业管理区域划分意见书", "房屋及建筑物面积清册", "业主名册", "建筑规划总平面图", "交付使用公共设施设备的证明", "物业管理用房配置证明", "其他有关的文件资料"]⟩
theorem rule_59f22f234ef8_12 (i : Nat) (e : Evidence) :
    review check_59f22f234ef8_12 i e = positive check_59f22f234ef8_12.mode ↔
    e.scope check_59f22f234ef8_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_59f22f234ef8_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_59f22f234ef8_12 i e
example : tests check_59f22f234ef8_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第十二条（节选）　红色资源实行保护责任人制度，保护责任人按照下列规定确定：（一）国家所有的，管理人或者使用人为保护责任人；（二）集体所有的，该集体组织为保护责任人；（三）私人所有的，所有人或者使用人为保护责任人；（四）权属不明确的，由市或者县（区）人民政府指定保护责任人。
按项核对办理规定
-/
def check_b828ce1a951d_12 : Rule :=
  ⟨"红色资源实行保护责任人制度，保护责任人按照下列规定确定：", .standard, ["国家所有的，管理人或者使用人为保护责任人", "集体所有的，该集体组织为保护责任人", "私人所有的，所有人或者使用人为保护责任人", "权属不明确的，由市或者县（区）人民政府指定保护责任人"]⟩
theorem rule_b828ce1a951d_12 (i : Nat) (e : Evidence) :
    review check_b828ce1a951d_12 i e = positive check_b828ce1a951d_12.mode ↔
    e.scope check_b828ce1a951d_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b828ce1a951d_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b828ce1a951d_12 i e
example : tests check_b828ce1a951d_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第三十二条（节选）　财政性科学技术经费支持以下自主创新活动：（一）对促进本市重点产业和战略性新兴产业发展具有重要作用的科学技术研究开发；（二）为在本市实施的国家级或者省级重大科学技术项目提供配套支持；（三）支持建设科学技术基础设施、购置科学技术仪器以及建设完善创业孵化器和研发公共服务平台，开展自主创新活动；（四）支持科学技术成果的应用转化、关键技术攻关产业化、产学研联盟、国际科技合作、社会事业、软科学研究和科技型中小企业的自主创新活动；（五）支持农业新品种、新技术的研究开发及推广应用；（六）支持科学技术普及和自主创新人才培养；（七）科学技术奖励；（八）知识产权创造、运用、保护和管理；（九）对符合条件的科学技术项目予以扶持；（十）其他与国家、省和本市经济社会发展相关的自主创新工作。
按项核对政策支持
-/
def check_a3d245287a44_32 : Rule :=
  ⟨"财政性科学技术经费支持以下自主创新活动：", .support, ["对促进本市重点产业和战略性新兴产业发展具有重要作用的科学技术研究开发", "为在本市实施的国家级或者省级重大科学技术项目提供配套支持", "支持建设科学技术基础设施、购置科学技术仪器以及建设完善创业孵化器和研发公共服务平台，开展自主创新活动", "支持科学技术成果的应用转化、关键技术攻关产业化、产学研联盟、国际科技合作、社会事业、软科学研究和科技型中小企业的自主创新活动", "支持农业新品种、新技术的研究开发及推广应用", "支持科学技术普及和自主创新人才培养", "科学技术奖励", "知识产权创造、运用、保护和管理", "对符合条件的科学技术项目予以扶持", "其他与国家、省和本市经济社会发展相关的自主创新工作"]⟩
theorem rule_a3d245287a44_32 (i : Nat) (e : Evidence) :
    review check_a3d245287a44_32 i e = positive check_a3d245287a44_32.mode ↔
    e.scope check_a3d245287a44_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3d245287a44_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a3d245287a44_32 i e
example : tests check_a3d245287a44_32 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
