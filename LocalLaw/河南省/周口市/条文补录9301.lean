import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第十二条（节选）　绿地建设责任按照下列规定确定：（一）政府投资或者政府投资为主建设的各类绿地，由城市绿化行政主管部门或者同级人民政府确定的部门负责；（二）单位附属绿地由本单位负责；（三）居住区附属绿地由开发建设单位负责；（四）生产绿地由经营单位或者个人负责。
按项核对办理规定
-/
def check_c638dae2c9b7_12 : Rule :=
  ⟨"绿地建设责任按照下列规定确定：", .standard, ["政府投资或者政府投资为主建设的各类绿地，由城市绿化行政主管部门或者同级人民政府确定的部门负责", "单位附属绿地由本单位负责", "居住区附属绿地由开发建设单位负责", "生产绿地由经营单位或者个人负责"]⟩
theorem rule_c638dae2c9b7_12 (i : Nat) (e : Evidence) :
    review check_c638dae2c9b7_12 i e = positive check_c638dae2c9b7_12.mode ↔
    e.scope check_c638dae2c9b7_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c638dae2c9b7_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c638dae2c9b7_12 i e
example : tests check_c638dae2c9b7_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第二十七条（节选）　城市绿地的保护和管理责任按照下列规定确定：（一）政府投资或者政府投资为主建设的绿地在建设质保期内由建设单位负责，质保期满后移交政府指定或者委托的单位负责；（二）单位附属绿地由本单位负责；（三）居住区附属绿地由业主或者业主委托的物业服务企业负责；（四）生产绿地由经营单位或者个人负责。
按项核对办理规定
-/
def check_c638dae2c9b7_27 : Rule :=
  ⟨"城市绿地的保护和管理责任按照下列规定确定：", .standard, ["政府投资或者政府投资为主建设的绿地在建设质保期内由建设单位负责，质保期满后移交政府指定或者委托的单位负责", "单位附属绿地由本单位负责", "居住区附属绿地由业主或者业主委托的物业服务企业负责", "生产绿地由经营单位或者个人负责"]⟩
theorem rule_c638dae2c9b7_27 (i : Nat) (e : Evidence) :
    review check_c638dae2c9b7_27 i e = positive check_c638dae2c9b7_27.mode ↔
    e.scope check_c638dae2c9b7_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c638dae2c9b7_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c638dae2c9b7_27 i e
example : tests check_c638dae2c9b7_27 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第二十条（节选）　学校应当加强文明校园建设，保障学生健康成长，遵守下列规定：（一）坚持立德树人，培育优良校风、教风、学风；（二）开展中华优秀传统文化、精神文明教育，加强学生文明行为养成教育、礼仪礼节教育和心理健康教育；（三）尊师重教，引导学生、家长、监护人以及其他人员自觉维护教学秩序；（四）加强师德师风建设，规范教育教学行为，禁止侮辱、谩骂、体罚学生；（五）完善校园文化设施，开展形式多样的校园文化活动，培育健康向上的校园文化；（六）净化绿化美化校园环境，建设美丽校园；（七）加强法治宣传教育，防止校园欺凌，建设安全文明校园。
按项核对办理要求
-/
def check_eb4b1286092b_20 : Rule :=
  ⟨"学校应当加强文明校园建设，保障学生健康成长，遵守下列规定：", .duty, ["坚持立德树人，培育优良校风、教风、学风", "开展中华优秀传统文化、精神文明教育，加强学生文明行为养成教育、礼仪礼节教育和心理健康教育", "尊师重教，引导学生、家长、监护人以及其他人员自觉维护教学秩序", "加强师德师风建设，规范教育教学行为，禁止侮辱、谩骂、体罚学生", "完善校园文化设施，开展形式多样的校园文化活动，培育健康向上的校园文化", "净化绿化美化校园环境，建设美丽校园", "加强法治宣传教育，防止校园欺凌，建设安全文明校园"]⟩
theorem rule_eb4b1286092b_20 (i : Nat) (e : Evidence) :
    review check_eb4b1286092b_20 i e = positive check_eb4b1286092b_20.mode ↔
    e.scope check_eb4b1286092b_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb4b1286092b_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb4b1286092b_20 i e
example : tests check_eb4b1286092b_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第二十一条（节选）　倡导下列活动和行为：（一）开展中华优秀传统文化、革命文化、社会主义先进文化传播和科学普及活动；（二）传承中华民族传统美德，培育和弘扬良好家风，敬老爱幼，和睦相处，建设文明家庭；（三）全民阅读，建设书香社会；（四）邻里之间互帮互助，宽容礼让；（五）绿色、环保、低碳生活，合理消费，节约水、电、气、暖等资源；（六）法律、法规倡导的其他活动和行为。
按项核对政策支持
-/
def check_eb4b1286092b_21 : Rule :=
  ⟨"倡导下列活动和行为：", .support, ["开展中华优秀传统文化、革命文化、社会主义先进文化传播和科学普及活动", "传承中华民族传统美德，培育和弘扬良好家风，敬老爱幼，和睦相处，建设文明家庭", "全民阅读，建设书香社会", "邻里之间互帮互助，宽容礼让", "绿色、环保、低碳生活，合理消费，节约水、电、气、暖等资源", "法律、法规倡导的其他活动和行为"]⟩
theorem rule_eb4b1286092b_21 (i : Nat) (e : Evidence) :
    review check_eb4b1286092b_21 i e = positive check_eb4b1286092b_21.mode ↔
    e.scope check_eb4b1286092b_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb4b1286092b_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb4b1286092b_21 i e
example : tests check_eb4b1286092b_21 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第二十二条（节选）　科学、文明、健康用餐，厉行勤俭节约，反对餐饮浪费，鼓励和支持下列行为：（一）使用公筷公勺，分餐进食；（二）按需点餐，适量取餐，践行“光盘行动”；（三）爱护餐具，保持餐桌卫生；（四）就餐结束随身带走剩余食品。
按项核对政策支持
-/
def check_eb4b1286092b_22 : Rule :=
  ⟨"科学、文明、健康用餐，厉行勤俭节约，反对餐饮浪费，鼓励和支持下列行为：", .support, ["使用公筷公勺，分餐进食", "按需点餐，适量取餐，践行“光盘行动”", "爱护餐具，保持餐桌卫生", "就餐结束随身带走剩余食品"]⟩
theorem rule_eb4b1286092b_22 (i : Nat) (e : Evidence) :
    review check_eb4b1286092b_22 i e = positive check_eb4b1286092b_22.mode ↔
    e.scope check_eb4b1286092b_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb4b1286092b_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb4b1286092b_22 i e
example : tests check_eb4b1286092b_22 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第三十九条（节选）　禁止下列船舶通过船闸：（一）船体受损、设备发生故障等影响通航建筑物运行安全的；（二）不具备夜航能力夜间过闸的；（三）船舶尺度、吃水深度超过船闸公示最大实际通过能力的；（四）法律、法规以及交通运输部规定的其他禁止过闸的船舶。
按项核对明列禁止
-/
def check_d8893af754f2_39 : Rule :=
  ⟨"禁止下列船舶通过船闸：", .ban, ["船体受损、设备发生故障等影响通航建筑物运行安全的", "不具备夜航能力夜间过闸的", "船舶尺度、吃水深度超过船闸公示最大实际通过能力的", "法律、法规以及交通运输部规定的其他禁止过闸的船舶"]⟩
theorem rule_d8893af754f2_39 (i : Nat) (e : Evidence) :
    review check_d8893af754f2_39 i e = positive check_d8893af754f2_39.mode ↔
    e.scope check_d8893af754f2_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d8893af754f2_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d8893af754f2_39 i e
example : tests check_d8893af754f2_39 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
