import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第十九条（节选）　在仙女寨区域内从事下列活动应当依法报有关部门审批，有关部门审批前应当书面征求仙女寨区域管理机构的意见：（一）张贴、悬挂大型户外广告；（二）举办大型体育赛事、节庆、演艺、游乐等活动；（三）拍摄电影、电视；（四）其他可能影响生态环境的活动。
按项核对办理要求
-/
def check_4f09f67f024d_19 : Rule :=
  ⟨"在仙女寨区域内从事下列活动应当依法报有关部门审批，有关部门审批前应当书面征求仙女寨区域管理机构的意见：", .duty, ["张贴、悬挂大型户外广告", "举办大型体育赛事、节庆、演艺、游乐等活动", "拍摄电影、电视", "其他可能影响生态环境的活动"]⟩
theorem rule_4f09f67f024d_19 (i : Nat) (e : Evidence) :
    review check_4f09f67f024d_19 i e = positive check_4f09f67f024d_19.mode ↔
    e.scope check_4f09f67f024d_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4f09f67f024d_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4f09f67f024d_19 i e
example : tests check_4f09f67f024d_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文节选
第四条（节选）　村民委员会在乡镇人民政府指导下做好以下工作：（一）通过村民会议将农村人居环境治理纳入村规民约；（二）引导和组织村民参与农村人居环境治理，开展日常检查，定期公布检查情况；（三）发现违法行为，及时劝阻并报告乡镇人民政府或者其他有权处理的部门。
按项核对列明工作
-/
def check_27f368b6d440_4 : Rule :=
  ⟨"村民委员会在乡镇人民政府指导下做好以下工作：", .task, ["通过村民会议将农村人居环境治理纳入村规民约", "引导和组织村民参与农村人居环境治理，开展日常检查，定期公布检查情况", "发现违法行为，及时劝阻并报告乡镇人民政府或者其他有权处理的部门"]⟩
theorem rule_27f368b6d440_4 (i : Nat) (e : Evidence) :
    review check_27f368b6d440_4 i e = positive check_27f368b6d440_4.mode ↔
    e.scope check_27f368b6d440_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_27f368b6d440_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_27f368b6d440_4 i e
example : tests check_27f368b6d440_4 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第十二条（节选）　禁止在下列区域建设住房：（一）永久基本农田区域；（二）饮用水水源一级保护区；（三）一级国家级公益林和Ⅰ级保护林地；（四）公路、铁路两侧和机场周边建筑控制区；（五）供水、供电、供气和通信等设施管理范围；（六）河道、湖泊和水利工程管理范围；（七）法律、法规禁止建设住房的其他区域。
按项核对明列禁止
-/
def check_a48e59a5e5f7_12 : Rule :=
  ⟨"禁止在下列区域建设住房：", .ban, ["永久基本农田区域", "饮用水水源一级保护区", "一级国家级公益林和Ⅰ级保护林地", "公路、铁路两侧和机场周边建筑控制区", "供水、供电、供气和通信等设施管理范围", "河道、湖泊和水利工程管理范围", "法律、法规禁止建设住房的其他区域"]⟩
theorem rule_a48e59a5e5f7_12 (i : Nat) (e : Evidence) :
    review check_a48e59a5e5f7_12 i e = positive check_a48e59a5e5f7_12.mode ↔
    e.scope check_a48e59a5e5f7_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a48e59a5e5f7_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a48e59a5e5f7_12 i e
example : tests check_a48e59a5e5f7_12 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第十五条（节选）　倡导下列文明行为：（一）使用公筷公勺或者实行分餐制；（二）使用节能、节水和可循环利用的产品，不选用一次性塑料制品；（三）使用普通话；（四）在公共场所不穿家居服；（五）优先选择步行、骑自行车或者乘坐公共交通工具出行；（六）其他倡导的文明行为。
按项核对政策支持
-/
def check_b0d5e4261d63_15 : Rule :=
  ⟨"倡导下列文明行为：", .support, ["使用公筷公勺或者实行分餐制", "使用节能、节水和可循环利用的产品，不选用一次性塑料制品", "使用普通话", "在公共场所不穿家居服", "优先选择步行、骑自行车或者乘坐公共交通工具出行", "其他倡导的文明行为"]⟩
theorem rule_b0d5e4261d63_15 (i : Nat) (e : Evidence) :
    review check_b0d5e4261d63_15 i e = positive check_b0d5e4261d63_15.mode ↔
    e.scope check_b0d5e4261d63_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0d5e4261d63_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b0d5e4261d63_15 i e
example : tests check_b0d5e4261d63_15 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第三十一条（节选）　湄江风景名胜区管理机构应当完善湄江风景名胜区内以下设施：（一）风景名胜区标志和路标、安全警示等标牌；（二）游客服务中心和供水、供电、公共厕所以及垃圾分类收运、污水处理等配套设施；（三）残疾人、老年人、未成年人、孕妇和母婴等旅游服务设施。
按项核对办理要求
-/
def check_b65071f4cc50_31 : Rule :=
  ⟨"湄江风景名胜区管理机构应当完善湄江风景名胜区内以下设施：", .duty, ["风景名胜区标志和路标、安全警示等标牌", "游客服务中心和供水、供电、公共厕所以及垃圾分类收运、污水处理等配套设施", "残疾人、老年人、未成年人、孕妇和母婴等旅游服务设施"]⟩
theorem rule_b65071f4cc50_31 (i : Nat) (e : Evidence) :
    review check_b65071f4cc50_31 i e = positive check_b65071f4cc50_31.mode ↔
    e.scope check_b65071f4cc50_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b65071f4cc50_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b65071f4cc50_31 i e
example : tests check_b65071f4cc50_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
