import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第十七条（节选）　在历史文化名城保护范围内进行下列活动，应当制订保护方案，经市住房和城乡建设部门会同文物主管部门批准，并依照有关法律、法规的规定办理相关手续：（一）改变园林绿地、河湖水系等自然状态的活动；（二）在核心保护范围内进行影视摄制、举办大型群众性活动；（三）其他影响传统格局、历史风貌或者历史建筑的活动。
按项核对办理要求
-/
def check_6327cbbf263b_17 : Rule :=
  ⟨"在历史文化名城保护范围内进行下列活动，应当制订保护方案，经市住房和城乡建设部门会同文物主管部门批准，并依照有关法律、法规的规定办理相关手续：", .duty, ["改变园林绿地、河湖水系等自然状态的活动", "在核心保护范围内进行影视摄制、举办大型群众性活动", "其他影响传统格局、历史风貌或者历史建筑的活动"]⟩
theorem rule_6327cbbf263b_17 (i : Nat) (e : Evidence) :
    review check_6327cbbf263b_17 i e = positive check_6327cbbf263b_17.mode ↔
    e.scope check_6327cbbf263b_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6327cbbf263b_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6327cbbf263b_17 i e
example : tests check_6327cbbf263b_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第九条（节选）　倡导下列文明行为：（一）遵守公共礼仪，讲究文明礼貌，使用文明用语，在公共场所衣着得体、不喧哗、不说粗话脏话；（二）等候服务时依次排队，保持适当距离，有序礼让；（三）乘坐公共交通工具时，先下后上，主动为老、弱、病、残、孕、幼等需要帮助的乘客让座；（四）节约能源资源，不使用不可降解塑料制品，绿色出行，优先使用公共交通工具；（五）文明用餐，使用公勺公筷，厉行节约，减少餐饮浪费；（六）举办集体婚礼、旅行婚礼等简朴健康的婚庆事宜，不办或者简单办理其他喜庆事宜；（七）培育尊老爱幼、互敬互爱、男女平等、勤俭持家、邻里和睦、讲究卫生等良好的家教家风，争创文明家庭；（八）厚养薄葬、节俭治丧、节地生态安葬、绿色环保祭祀；（九）积极参加全民健身、全民阅读等有益身心健康的文体娱乐活动；（十）其他有益于自然、社会、家庭和谐发展的行为。
按项核对政策支持
-/
def check_b11a3c6d4e53_9 : Rule :=
  ⟨"倡导下列文明行为：", .support, ["遵守公共礼仪，讲究文明礼貌，使用文明用语，在公共场所衣着得体、不喧哗、不说粗话脏话", "等候服务时依次排队，保持适当距离，有序礼让", "乘坐公共交通工具时，先下后上，主动为老、弱、病、残、孕、幼等需要帮助的乘客让座", "节约能源资源，不使用不可降解塑料制品，绿色出行，优先使用公共交通工具", "文明用餐，使用公勺公筷，厉行节约，减少餐饮浪费", "举办集体婚礼、旅行婚礼等简朴健康的婚庆事宜，不办或者简单办理其他喜庆事宜", "培育尊老爱幼、互敬互爱、男女平等、勤俭持家、邻里和睦、讲究卫生等良好的家教家风，争创文明家庭", "厚养薄葬、节俭治丧、节地生态安葬、绿色环保祭祀", "积极参加全民健身、全民阅读等有益身心健康的文体娱乐活动", "其他有益于自然、社会、家庭和谐发展的行为"]⟩
theorem rule_b11a3c6d4e53_9 (i : Nat) (e : Evidence) :
    review check_b11a3c6d4e53_9 i e = positive check_b11a3c6d4e53_9.mode ↔
    e.scope check_b11a3c6d4e53_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b11a3c6d4e53_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b11a3c6d4e53_9 i e
example : tests check_b11a3c6d4e53_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第十条（节选）　践行爱国主义，遵守下列文明行为规范：（一）爱护国旗、国徽，尊重国歌；（二）维护英雄烈士的姓名、肖像、名誉、荣誉；（三）不宣扬、美化侵略战争和侵略行为；（四）不发表、传播侮辱和分裂国家的言论；（五）国家倡导的其他爱国行为。
按项核对办理规定
-/
def check_b11a3c6d4e53_10 : Rule :=
  ⟨"践行爱国主义，遵守下列文明行为规范：", .standard, ["爱护国旗、国徽，尊重国歌", "维护英雄烈士的姓名、肖像、名誉、荣誉", "不宣扬、美化侵略战争和侵略行为", "不发表、传播侮辱和分裂国家的言论", "国家倡导的其他爱国行为"]⟩
theorem rule_b11a3c6d4e53_10 (i : Nat) (e : Evidence) :
    review check_b11a3c6d4e53_10 i e = positive check_b11a3c6d4e53_10.mode ↔
    e.scope check_b11a3c6d4e53_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b11a3c6d4e53_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b11a3c6d4e53_10 i e
example : tests check_b11a3c6d4e53_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第十五条（节选）　文明旅游，遵守下列文明行为规范：（一）尊重当地历史文化传统、风俗习惯和宗教信仰；（二）不在景区、景点乱扔垃圾，不在景物、设施上刻划、涂画、张贴、攀爬；（三）服从景区景点管理，不破坏景区景点秩序，不危害自身和他人人身安全；（四）其他文明旅游的行为规范。
按项核对办理规定
-/
def check_b11a3c6d4e53_15 : Rule :=
  ⟨"文明旅游，遵守下列文明行为规范：", .standard, ["尊重当地历史文化传统、风俗习惯和宗教信仰", "不在景区、景点乱扔垃圾，不在景物、设施上刻划、涂画、张贴、攀爬", "服从景区景点管理，不破坏景区景点秩序，不危害自身和他人人身安全", "其他文明旅游的行为规范"]⟩
theorem rule_b11a3c6d4e53_15 (i : Nat) (e : Evidence) :
    review check_b11a3c6d4e53_15 i e = positive check_b11a3c6d4e53_15.mode ↔
    e.scope check_b11a3c6d4e53_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b11a3c6d4e53_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b11a3c6d4e53_15 i e
example : tests check_b11a3c6d4e53_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
