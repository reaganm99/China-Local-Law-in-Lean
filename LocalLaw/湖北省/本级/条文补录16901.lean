import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第二十条（节选）　禁止使用下列渔具和捕捞方法：（一）电力捕鱼、炸鱼、毒鱼、毒水禽、鱼鹰捕鱼；（二）迷魂阵、密封阵、拦河大毫、密眼网具、滚钩、镣业、灯叉；
按共同前提逐项核对前两项归属
-/
def check_0cb718d21210_20 : Rule :=
  ⟨"禁止使用下列渔具和捕捞方法", .member, "电力捕鱼、炸鱼、毒鱼、毒水禽、鱼鹰捕鱼", "迷魂阵、密封阵、拦河大毫、密眼网具、滚钩、镣业、灯叉"⟩
theorem rule_0cb718d21210_20 (e : Evidence) (i : Position) :
    review check_0cb718d21210_20 e i = .listed ↔
    e.applies check_0cb718d21210_20 i (words check_0cb718d21210_20 i) = .yes ∧
    e.fact check_0cb718d21210_20 i (words check_0cb718d21210_20 i) = .yes :=
  positive_iff check_0cb718d21210_20 e i
example : tests check_0cb718d21210_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第十九条（节选）　风景名胜区管理机构应当建立健全风景名胜资源保护的各项管理制度和技术规范，对风景名胜资源进行调查评估、鉴定登记、建立档案，并会同有关部门按照下列规定进行保护：（一）划定生态保护区域，保护野生动植物及其栖息、生长环境，维护生态平衡；（二）划定文物古迹、历史建筑、传统民居等保护范围和建设控制地带，设立标志，并采取防火、防洪、避雷、防震、防蛀、防腐、防盗等措施；
按共同前提逐项核对前两项归属
-/
def check_bb41621a16cb_19 : Rule :=
  ⟨"风景名胜区管理机构应当建立健全风景名胜资源保护的各项管理制度和技术规范，对风景名胜资源进行调查评估、鉴定登记、建立档案，并会同有关部门按照下列规定进行保护", .member, "划定生态保护区域，保护野生动植物及其栖息、生长环境，维护生态平衡", "划定文物古迹、历史建筑、传统民居等保护范围和建设控制地带，设立标志，并采取防火、防洪、避雷、防震、防蛀、防腐、防盗等措施"⟩
theorem rule_bb41621a16cb_19 (e : Evidence) (i : Position) :
    review check_bb41621a16cb_19 e i = .listed ↔
    e.applies check_bb41621a16cb_19 i (words check_bb41621a16cb_19 i) = .yes ∧
    e.fact check_bb41621a16cb_19 i (words check_bb41621a16cb_19 i) = .yes :=
  positive_iff check_bb41621a16cb_19 e i
example : tests check_bb41621a16cb_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第四十条（节选）　从事小餐饮服务活动，应当符合下列条件，取得小餐饮经营许可证：（一）具有固定的经营场所，保持经营场所环境卫生整洁，与污染源保持规定的距离；（二）食品经营场所设在室内，食品处理区与就餐场所、卫生间有效隔离，制作冷荤凉菜应当设置专用操作间；
按共同前提逐项核对前两项归属
-/
def check_73230c315ebb_40 : Rule :=
  ⟨"从事小餐饮服务活动，应当符合下列条件，取得小餐饮经营许可证", .member, "具有固定的经营场所，保持经营场所环境卫生整洁，与污染源保持规定的距离", "食品经营场所设在室内，食品处理区与就餐场所、卫生间有效隔离，制作冷荤凉菜应当设置专用操作间"⟩
theorem rule_73230c315ebb_40 (e : Evidence) (i : Position) :
    review check_73230c315ebb_40 e i = .listed ↔
    e.applies check_73230c315ebb_40 i (words check_73230c315ebb_40 i) = .yes ∧
    e.fact check_73230c315ebb_40 i (words check_73230c315ebb_40 i) = .yes :=
  positive_iff check_73230c315ebb_40 e i
example : tests check_73230c315ebb_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第三十一条（节选）　高速公路用地范围按照以下标准确定：（一）高速公路边沟（隔离栅）外缘起1米的区域；（二）无高速公路边沟（隔离栅）的，为公路路沿石外缘起5米的区域；
按共同前提逐项核对前两项归属
-/
def check_b3ba3e7c2f82_31 : Rule :=
  ⟨"高速公路用地范围按照以下标准确定", .member, "高速公路边沟（隔离栅）外缘起1米的区域", "无高速公路边沟（隔离栅）的，为公路路沿石外缘起5米的区域"⟩
theorem rule_b3ba3e7c2f82_31 (e : Evidence) (i : Position) :
    review check_b3ba3e7c2f82_31 e i = .listed ↔
    e.applies check_b3ba3e7c2f82_31 i (words check_b3ba3e7c2f82_31 i) = .yes ∧
    e.fact check_b3ba3e7c2f82_31 i (words check_b3ba3e7c2f82_31 i) = .yes :=
  positive_iff check_b3ba3e7c2f82_31 e i
example : tests check_b3ba3e7c2f82_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
