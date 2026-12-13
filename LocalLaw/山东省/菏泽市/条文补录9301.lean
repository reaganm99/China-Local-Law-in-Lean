import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第二十八条（节选）　承办单位应当采取下列措施，主动发现问题、解决问题：（一）定期分析诉求事项办理情况；（二）预判季节性、周期性问题，制定工作预案；（三）研究新业态、新领域问题，加强服务指导和监督管理；（四）积极对接企业和群众需求，开展源头治理。
按项核对办理要求
-/
def check_53de64e33115_28 : Rule :=
  ⟨"承办单位应当采取下列措施，主动发现问题、解决问题：", .duty, ["定期分析诉求事项办理情况", "预判季节性、周期性问题，制定工作预案", "研究新业态、新领域问题，加强服务指导和监督管理", "积极对接企业和群众需求，开展源头治理"]⟩
theorem rule_53de64e33115_28 (i : Nat) (e : Evidence) :
    review check_53de64e33115_28 i e = positive check_53de64e33115_28.mode ↔
    e.scope check_53de64e33115_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_53de64e33115_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_53de64e33115_28 i e
example : tests check_53de64e33115_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第四十四条（节选）　对被测房间室温不合格的天数，供热企业应当按照下列标准向热用户退还热费：（一）室内温度在十六摄氏度以上、十八摄氏度（不含十八摄氏度）以下的，退还不合格天数收费额的百分之三十；（二）室内温度在十四摄氏度以上、十六摄氏度（含十六摄氏度）以下的，退还不合格天数收费额的百分之五十；（三）室内温度低于十四摄氏度（含十四摄氏度）的，按日退还全额热费。
按项核对办理要求
-/
def check_bc7809cddabc_44 : Rule :=
  ⟨"对被测房间室温不合格的天数，供热企业应当按照下列标准向热用户退还热费：", .duty, ["室内温度在十六摄氏度以上、十八摄氏度（不含十八摄氏度）以下的，退还不合格天数收费额的百分之三十", "室内温度在十四摄氏度以上、十六摄氏度（含十六摄氏度）以下的，退还不合格天数收费额的百分之五十", "室内温度低于十四摄氏度（含十四摄氏度）的，按日退还全额热费"]⟩
theorem rule_bc7809cddabc_44 (i : Nat) (e : Evidence) :
    review check_bc7809cddabc_44 i e = positive check_bc7809cddabc_44.mode ↔
    e.scope check_bc7809cddabc_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc7809cddabc_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bc7809cddabc_44 i e
example : tests check_bc7809cddabc_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第十一条（节选）　倡导下列行为：（一）言行文明，衣着得体，举止端庄；（二）节约资源，低碳生活，绿色消费；（三）移风易俗，喜事简办，厚养薄葬；（四）诚信经营，公平竞争，文明服务；（五）尊老爱幼，邻里和谐，涵养家风；（六）维护先烈，尊崇英模，传承精神；（七）崇尚科学，尊师重教，家校共育；（八）文明就医，恪守医德，医患和谐；（九）文明用餐，适量点餐，杜绝浪费；（十）文明上网，远离谣言，弘扬正气；（十一）文明出行，自觉排队，礼让他人；（十二）文明旅游，尊重习俗，爱护文物；（十三）文明施工，按章操作，规范管理；（十四）文明如厕，及时清洁，保持卫生；（十五）其他有益于自然、社会、家庭和谐的行为。
按项核对政策支持
-/
def check_a34fb5399ec2_11 : Rule :=
  ⟨"倡导下列行为：", .support, ["言行文明，衣着得体，举止端庄", "节约资源，低碳生活，绿色消费", "移风易俗，喜事简办，厚养薄葬", "诚信经营，公平竞争，文明服务", "尊老爱幼，邻里和谐，涵养家风", "维护先烈，尊崇英模，传承精神", "崇尚科学，尊师重教，家校共育", "文明就医，恪守医德，医患和谐", "文明用餐，适量点餐，杜绝浪费", "文明上网，远离谣言，弘扬正气", "文明出行，自觉排队，礼让他人", "文明旅游，尊重习俗，爱护文物", "文明施工，按章操作，规范管理", "文明如厕，及时清洁，保持卫生", "其他有益于自然、社会、家庭和谐的行为"]⟩
theorem rule_a34fb5399ec2_11 (i : Nat) (e : Evidence) :
    review check_a34fb5399ec2_11 i e = positive check_a34fb5399ec2_11.mode ↔
    e.scope check_a34fb5399ec2_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a34fb5399ec2_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a34fb5399ec2_11 i e
example : tests check_a34fb5399ec2_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第十条（节选）　文化主管部门可以采取下列措施，支持代表性传承人开展传承与传播活动：（一）提供必要的传承、传播场所；（二）提供必要的经费资助代表性传承人开展授徒、传艺等活动；（三）组织开展研讨交流、学习培训等活动；（四）支持代表性传承人参与非物质文化遗产代表性项目的展示、展演、传播等社会公益性活动；（五）支持代表性传承人以专职、兼职方式到学校开展非物质文化遗产传承教育教学；（六）资助对非物质文化遗产代表性项目有关实物、资料的录像、影印、出版等；（七）支持代表性传承人开展传承与传播活动的其他措施。
按项核对可选方式
-/
def check_051a3892848a_10 : Rule :=
  ⟨"文化主管部门可以采取下列措施，支持代表性传承人开展传承与传播活动：", .option, ["提供必要的传承、传播场所", "提供必要的经费资助代表性传承人开展授徒、传艺等活动", "组织开展研讨交流、学习培训等活动", "支持代表性传承人参与非物质文化遗产代表性项目的展示、展演、传播等社会公益性活动", "支持代表性传承人以专职、兼职方式到学校开展非物质文化遗产传承教育教学", "资助对非物质文化遗产代表性项目有关实物、资料的录像、影印、出版等", "支持代表性传承人开展传承与传播活动的其他措施"]⟩
theorem rule_051a3892848a_10 (i : Nat) (e : Evidence) :
    review check_051a3892848a_10 i e = positive check_051a3892848a_10.mode ↔
    e.scope check_051a3892848a_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_051a3892848a_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_051a3892848a_10 i e
example : tests check_051a3892848a_10 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
