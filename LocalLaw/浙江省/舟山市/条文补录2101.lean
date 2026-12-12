import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第八条（节选）　村（居）民委员会、住宅区业主委员会可以召集村（居）民会议、业主大会会议制定养犬规约，并监督实施。
许可条件与完整事项
-/
def check_771c48d5516c_8 : Rule := ⟨.may, none, some "村（居）民委员会、住宅区业主委员会", .none, "召集村（居）民会议、业主大会会议制定养犬规约，并监督实施"⟩
theorem rule_771c48d5516c_8 (e : Evidence) :
    review check_771c48d5516c_8 e = .allowed ↔ established check_771c48d5516c_8 e :=
  established_iff check_771c48d5516c_8 e
example : tests check_771c48d5516c_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第二十八条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_f406f8e72cc4_28 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_f406f8e72cc4_28 (e : Evidence) :
    review check_f406f8e72cc4_28 e = .allowed ↔ established check_f406f8e72cc4_28 e :=
  established_iff check_f406f8e72cc4_28 e
example : tests check_f406f8e72cc4_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第四十四条（节选）　市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规三十日前，可以将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见。
许可条件与完整事项
-/
def check_f406f8e72cc4_44 : Rule := ⟨.may, some "市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规三十日前", none, .none, "将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见"⟩
theorem rule_f406f8e72cc4_44 (e : Evidence) :
    review check_f406f8e72cc4_44 e = .allowed ↔ established check_f406f8e72cc4_44 e :=
  established_iff check_f406f8e72cc4_44 e
example : tests check_f406f8e72cc4_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第十五条（节选）　因维护公共利益需要，市人民政府可以报请省人民政府对网约车运价采取价格干预措施。
许可条件与完整事项
-/
def check_f6201bbfb285_15 : Rule := ⟨.may, some "因维护公共利益需要", some "市人民政府", .none, "报请省人民政府对网约车运价采取价格干预措施"⟩
theorem rule_f6201bbfb285_15 (e : Evidence) :
    review check_f6201bbfb285_15 e = .allowed ↔ established check_f6201bbfb285_15 e :=
  established_iff check_f6201bbfb285_15 e
example : tests check_f6201bbfb285_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第十五条（节选）　乡(镇)人民政府、街道办事处可以将居家养老服务用房交由村民委员会、居民委员会负责管理。
许可条件与完整事项
-/
def check_85b183fcd6e9_15 : Rule := ⟨.may, none, some "乡(镇)人民政府、街道办事处", .none, "将居家养老服务用房交由村民委员会、居民委员会负责管理"⟩
theorem rule_85b183fcd6e9_15 (e : Evidence) :
    review check_85b183fcd6e9_15 e = .allowed ↔ established check_85b183fcd6e9_15 e :=
  established_iff check_85b183fcd6e9_15 e
example : tests check_85b183fcd6e9_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第三十条（节选）　市、县（区）人民政府可以通过政府首购、订购等非招标采购方式，采购新产品、新技术、新服务，支持科技成果转化。
许可条件与方式
-/
def check_f721f1f9ba54_30 : Rule := ⟨.may, none, some "市、县（区）人民政府", .method "通过政府首购、订购等非招标采购方式", "采购新产品、新技术、新服务，支持科技成果转化"⟩
theorem rule_f721f1f9ba54_30 (e : Evidence) :
    review check_f721f1f9ba54_30 e = .allowed ↔ established check_f721f1f9ba54_30 e :=
  established_iff check_f721f1f9ba54_30 e
example : tests check_f721f1f9ba54_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
