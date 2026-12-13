import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第六十条（节选）　已经办理预购商品房抵押权预告登记的，购房人办理国有建设用地使用权及房屋所有权转移登记后，其抵押权预告登记转为抵押权登记，抵押权预告登记日期即为抵押权登记日期。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_33d26e8efb13_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "已经办理预购商品房抵押权预告登记的，购房人办理国有建设用地使用权及房屋所有权转移登记后" && !excepted && (stage == 3) then some "其抵押权预告登记转为抵押权登记，抵押权预告登记日期即为抵押权登记日期" else none
theorem rule_33d26e8efb13_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_33d26e8efb13_60 s c e stage).isSome = true ↔
    s = true ∧ c "已经办理预购商品房抵押权预告登记的，购房人办理国有建设用地使用权及房屋所有权转移登记后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_33d26e8efb13_60, and_assoc, apply_ite Option.isSome]
example : check_33d26e8efb13_60 true (fun _ => true) false 3 = some "其抵押权预告登记转为抵押权登记，抵押权预告登记日期即为抵押权登记日期" := rfl
example : check_33d26e8efb13_60 true (fun _ => false) false 3 = none := rfl
example : check_33d26e8efb13_60 true (fun _ => true) true 3 = none := rfl
example : check_33d26e8efb13_60 true (fun _ => true) false 0 = none := rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第二十条（节选）　由市气象主管机构申请公安机关批准后，委托取得危险货物运输许可的单位运输；
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f6cb13ad1e55_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "由市气象主管机构申请公安机关批准后" && !excepted && (stage == 3) then some "委托取得危险货物运输许可的单位运输" else none
theorem rule_f6cb13ad1e55_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f6cb13ad1e55_20 s c e stage).isSome = true ↔
    s = true ∧ c "由市气象主管机构申请公安机关批准后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_f6cb13ad1e55_20, and_assoc, apply_ite Option.isSome]
example : check_f6cb13ad1e55_20 true (fun _ => true) false 3 = some "委托取得危险货物运输许可的单位运输" := rfl
example : check_f6cb13ad1e55_20 true (fun _ => false) false 3 = none := rfl
example : check_f6cb13ad1e55_20 true (fun _ => true) true 3 = none := rfl
example : check_f6cb13ad1e55_20 true (fun _ => true) false 0 = none := rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第二十八条（节选）　市人大常委会通过人事任免案后，以市人大常委会文件通知有关单位，并及时在市人大常委会公报、《天津日报》和天津人大网站上刊登。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_989fe93b7488_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人大常委会通过人事任免案后" && !excepted && (stage == 3) then some "以市人大常委会文件通知有关单位，并及时在市人大常委会公报、《天津日报》和天津人大网站上刊登" else none
theorem rule_989fe93b7488_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_989fe93b7488_28 s c e stage).isSome = true ↔
    s = true ∧ c "市人大常委会通过人事任免案后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_989fe93b7488_28, and_assoc, apply_ite Option.isSome]
example : check_989fe93b7488_28 true (fun _ => true) false 3 = some "以市人大常委会文件通知有关单位，并及时在市人大常委会公报、《天津日报》和天津人大网站上刊登" := rfl
example : check_989fe93b7488_28 true (fun _ => false) false 3 = none := rfl
example : check_989fe93b7488_28 true (fun _ => true) true 3 = none := rfl
example : check_989fe93b7488_28 true (fun _ => true) false 0 = none := rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第五条（节选）　人大常委会办公厅（室）按照统筹兼顾的原则，着眼于经济建设、政治建设、文化建设、社会建设、生态文明建设各方面，经与专门委员会或者人大常委会工作机构充分协商、综合平衡后，提出人大常委会听取和审议专项工作报告的年度议题草案。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cbb8d993db2b_5 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "人大常委会办公厅（室）按照统筹兼顾的原则，着眼于经济建设、政治建设、文化建设、社会建设、生态文明建设各方面，经与专门委员会或者人大常委会工作机构充分协商、综合平衡后" && !excepted && (stage == 3) then some "提出人大常委会听取和审议专项工作报告的年度议题草案" else none
theorem rule_cbb8d993db2b_5 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cbb8d993db2b_5 s c e stage).isSome = true ↔
    s = true ∧ c "人大常委会办公厅（室）按照统筹兼顾的原则，着眼于经济建设、政治建设、文化建设、社会建设、生态文明建设各方面，经与专门委员会或者人大常委会工作机构充分协商、综合平衡后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_cbb8d993db2b_5, and_assoc, apply_ite Option.isSome]
example : check_cbb8d993db2b_5 true (fun _ => true) false 3 = some "提出人大常委会听取和审议专项工作报告的年度议题草案" := rfl
example : check_cbb8d993db2b_5 true (fun _ => false) false 3 = none := rfl
example : check_cbb8d993db2b_5 true (fun _ => true) true 3 = none := rfl
example : check_cbb8d993db2b_5 true (fun _ => true) false 0 = none := rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第十五条（节选）　有关专门委员会或者人大常委会有关工作机构在审议意见送交后三个月内，应当了解人民政府、监察委员会、人民法院或者人民检察院研究处理的情况，进行跟踪督查，并督促人民政府、监察委员会、人民法院或者人民检察院按照审议意见规定的时限，将研究处理情况由其办事机构送交有关专门委员会或者人大常委会有关工作机构征求意见后，向人大常委会提出书面报告。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cbb8d993db2b_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "有关专门委员会或者人大常委会有关工作机构在审议意见送交后三个月内，应当了解人民政府、监察委员会、人民法院或者人民检察院研究处理的情况，进行跟踪督查，并督促人民政府、监察委员会、人民法院或者人民检察院按照审议意见规定的时限，将研究处理情况由其办事机构送交有关专门委员会或者人大常委会有关工作机构征求意见后" && !excepted && (stage == 3) then some "向人大常委会提出书面报告" else none
theorem rule_cbb8d993db2b_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cbb8d993db2b_15 s c e stage).isSome = true ↔
    s = true ∧ c "有关专门委员会或者人大常委会有关工作机构在审议意见送交后三个月内，应当了解人民政府、监察委员会、人民法院或者人民检察院研究处理的情况，进行跟踪督查，并督促人民政府、监察委员会、人民法院或者人民检察院按照审议意见规定的时限，将研究处理情况由其办事机构送交有关专门委员会或者人大常委会有关工作机构征求意见后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_cbb8d993db2b_15, and_assoc, apply_ite Option.isSome]
example : check_cbb8d993db2b_15 true (fun _ => true) false 3 = some "向人大常委会提出书面报告" := rfl
example : check_cbb8d993db2b_15 true (fun _ => false) false 3 = none := rfl
example : check_cbb8d993db2b_15 true (fun _ => true) true 3 = none := rfl
example : check_cbb8d993db2b_15 true (fun _ => true) false 0 = none := rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第三十一条（节选）　制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的，审查中止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0c36f6d1d318_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的" && !excepted && true then some "审查中止" else none
theorem rule_0c36f6d1d318_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0c36f6d1d318_31 s c e stage).isSome = true ↔
    s = true ∧ c "制定机关根据审查意见提出修改、废止规范性文件的处理计划或者书面处理意见的" = true ∧ e = false := by
  simp [check_0c36f6d1d318_31, and_assoc, apply_ite Option.isSome]
example : check_0c36f6d1d318_31 true (fun _ => true) false 0 = some "审查中止" := rfl
example : check_0c36f6d1d318_31 true (fun _ => false) false 0 = none := rfl
example : check_0c36f6d1d318_31 true (fun _ => true) true 0 = none := rfl
example : check_0c36f6d1d318_31 false (fun _ => true) false 1 = none := rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第五十二条（节选）　市人民代表大会选举的市人民代表大会常务委员会组成人员，市长、副市长，市监察委员会主任，市高级人民法院院长，市人民检察院检察长，通过的专门委员会成员，在依照法定程序产生后，公开进行宪法宣誓。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_afc2181346ad_52 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会选举的市人民代表大会常务委员会组成人员，市长、副市长，市监察委员会主任，市高级人民法院院长，市人民检察院检察长，通过的专门委员会成员，在依照法定程序产生后" && !excepted && (stage == 3) then some "公开进行宪法宣誓" else none
theorem rule_afc2181346ad_52 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_afc2181346ad_52 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会选举的市人民代表大会常务委员会组成人员，市长、副市长，市监察委员会主任，市高级人民法院院长，市人民检察院检察长，通过的专门委员会成员，在依照法定程序产生后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_afc2181346ad_52, and_assoc, apply_ite Option.isSome]
example : check_afc2181346ad_52 true (fun _ => true) false 3 = some "公开进行宪法宣誓" := rfl
example : check_afc2181346ad_52 true (fun _ => false) false 3 = none := rfl
example : check_afc2181346ad_52 true (fun _ => true) true 3 = none := rfl
example : check_afc2181346ad_52 true (fun _ => true) false 0 = none := rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第七十二条（节选）　市人民代表大会常务委员会组成人员，市长、副市长，市监察委员会主任，市高级人民法院院长，市人民检察院检察长，在市人民代表大会会议期间辞职或者被罢免的，以市人民代表大会公告予以公布。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_afc2181346ad_72 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会常务委员会组成人员，市长、副市长，市监察委员会主任，市高级人民法院院长，市人民检察院检察长，在市人民代表大会会议期间辞职或者被罢免的" && !excepted && true then some "以市人民代表大会公告予以公布" else none
theorem rule_afc2181346ad_72 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_afc2181346ad_72 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会常务委员会组成人员，市长、副市长，市监察委员会主任，市高级人民法院院长，市人民检察院检察长，在市人民代表大会会议期间辞职或者被罢免的" = true ∧ e = false := by
  simp [check_afc2181346ad_72, and_assoc, apply_ite Option.isSome]
example : check_afc2181346ad_72 true (fun _ => true) false 0 = some "以市人民代表大会公告予以公布" := rfl
example : check_afc2181346ad_72 true (fun _ => false) false 0 = none := rfl
example : check_afc2181346ad_72 true (fun _ => true) true 0 = none := rfl
example : check_afc2181346ad_72 false (fun _ => true) false 1 = none := rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第十八条（节选）　在工资集体协商会议召开的五个工作日前，双方各自向对方提供协商方案以及与协商方案相关的信息和资料。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_47fa301e08d2_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "在工资集体协商会议召开的五个工作日前" && !excepted && (stage == 1) then some "双方各自向对方提供协商方案以及与协商方案相关的信息和资料" else none
theorem rule_47fa301e08d2_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_47fa301e08d2_18 s c e stage).isSome = true ↔
    s = true ∧ c "在工资集体协商会议召开的五个工作日前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_47fa301e08d2_18, and_assoc, apply_ite Option.isSome]
example : check_47fa301e08d2_18 true (fun _ => true) false 1 = some "双方各自向对方提供协商方案以及与协商方案相关的信息和资料" := rfl
example : check_47fa301e08d2_18 true (fun _ => false) false 1 = none := rfl
example : check_47fa301e08d2_18 true (fun _ => true) true 1 = none := rfl
example : check_47fa301e08d2_18 true (fun _ => true) false 0 = none := rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第二十四条（节选）　单位撤销、破产或者解散的，欠缴职工的住房公积金及其利息，比照所欠职工工资优先予以偿还。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_545467a8a381_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "单位撤销、破产或者解散的" && !excepted && true then some "欠缴职工的住房公积金及其利息，比照所欠职工工资优先予以偿还" else none
theorem rule_545467a8a381_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_545467a8a381_24 s c e stage).isSome = true ↔
    s = true ∧ c "单位撤销、破产或者解散的" = true ∧ e = false := by
  simp [check_545467a8a381_24, and_assoc, apply_ite Option.isSome]
example : check_545467a8a381_24 true (fun _ => true) false 0 = some "欠缴职工的住房公积金及其利息，比照所欠职工工资优先予以偿还" := rfl
example : check_545467a8a381_24 true (fun _ => false) false 0 = none := rfl
example : check_545467a8a381_24 true (fun _ => true) true 0 = none := rfl
example : check_545467a8a381_24 false (fun _ => true) false 1 = none := rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第二十八条（节选）　无继承人也无受遗赠人的，职工住房公积金账户内的存储余额纳入住房公积金的增值收益；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_545467a8a381_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "无继承人也无受遗赠人的" && !excepted && true then some "职工住房公积金账户内的存储余额纳入住房公积金的增值收益" else none
theorem rule_545467a8a381_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_545467a8a381_28 s c e stage).isSome = true ↔
    s = true ∧ c "无继承人也无受遗赠人的" = true ∧ e = false := by
  simp [check_545467a8a381_28, and_assoc, apply_ite Option.isSome]
example : check_545467a8a381_28 true (fun _ => true) false 0 = some "职工住房公积金账户内的存储余额纳入住房公积金的增值收益" := rfl
example : check_545467a8a381_28 true (fun _ => false) false 0 = none := rfl
example : check_545467a8a381_28 true (fun _ => true) true 0 = none := rfl
example : check_545467a8a381_28 false (fun _ => true) false 1 = none := rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第二十七条（节选）　利用财政资金设立的研究开发机构、高等院校和国有企业在实施科技成果转化过程中，通过协议定价、在技术交易市场挂牌交易、拍卖等方式确定科技成果价格后市场价格发生变化的，或者以科技成果对外投资实施转化发生亏损的，其决策程序符合法律、法规、规章规定，且勤勉尽责，未牟取私利的，对单位负责人不作负面评价，免除相关决策责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6fa23c517bf7_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "利用财政资金设立的研究开发机构、高等院校和国有企业在实施科技成果转化过程中，通过协议定价、在技术交易市场挂牌交易、拍卖等方式确定科技成果价格后市场价格发生变化的，或者以科技成果对外投资实施转化发生亏损的，其决策程序符合法律、法规、规章规定，且勤勉尽责，未牟取私利的" && !excepted && true then some "对单位负责人不作负面评价，免除相关决策责任" else none
theorem rule_6fa23c517bf7_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6fa23c517bf7_27 s c e stage).isSome = true ↔
    s = true ∧ c "利用财政资金设立的研究开发机构、高等院校和国有企业在实施科技成果转化过程中，通过协议定价、在技术交易市场挂牌交易、拍卖等方式确定科技成果价格后市场价格发生变化的，或者以科技成果对外投资实施转化发生亏损的，其决策程序符合法律、法规、规章规定，且勤勉尽责，未牟取私利的" = true ∧ e = false := by
  simp [check_6fa23c517bf7_27, and_assoc, apply_ite Option.isSome]
example : check_6fa23c517bf7_27 true (fun _ => true) false 0 = some "对单位负责人不作负面评价，免除相关决策责任" := rfl
example : check_6fa23c517bf7_27 true (fun _ => false) false 0 = none := rfl
example : check_6fa23c517bf7_27 true (fun _ => true) true 0 = none := rfl
example : check_6fa23c517bf7_27 false (fun _ => true) false 1 = none := rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第三十条（节选）　选民登记结束后，选举委员会在选举日的二十日以前张榜公布选民名单，制发选民证，公布选举日期和地点。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_6c08b68ed8d9_30 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "选民登记结束后" && !excepted && (stage == 3) then some "选举委员会在选举日的二十日以前张榜公布选民名单，制发选民证，公布选举日期和地点" else none
theorem rule_6c08b68ed8d9_30 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_6c08b68ed8d9_30 s c e stage).isSome = true ↔
    s = true ∧ c "选民登记结束后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_6c08b68ed8d9_30, and_assoc, apply_ite Option.isSome]
example : check_6c08b68ed8d9_30 true (fun _ => true) false 3 = some "选举委员会在选举日的二十日以前张榜公布选民名单，制发选民证，公布选举日期和地点" := rfl
example : check_6c08b68ed8d9_30 true (fun _ => false) false 3 = none := rfl
example : check_6c08b68ed8d9_30 true (fun _ => true) true 3 = none := rfl
example : check_6c08b68ed8d9_30 true (fun _ => true) false 0 = none := rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第三十四条（节选）　国家机关及其工作人员违反本条例规定，侵犯华侨合法权益的，对直接负责的主管人员和其他直接责任人员依法给予处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_afcb3a1cbe7d_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家机关及其工作人员违反本条例规定，侵犯华侨合法权益的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员依法给予处理" else none
theorem rule_afcb3a1cbe7d_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_afcb3a1cbe7d_34 s c e stage).isSome = true ↔
    s = true ∧ c "国家机关及其工作人员违反本条例规定，侵犯华侨合法权益的" = true ∧ e = false := by
  simp [check_afcb3a1cbe7d_34, and_assoc, apply_ite Option.isSome]
example : check_afcb3a1cbe7d_34 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员依法给予处理" := rfl
example : check_afcb3a1cbe7d_34 true (fun _ => false) false 0 = none := rfl
example : check_afcb3a1cbe7d_34 true (fun _ => true) true 0 = none := rfl
example : check_afcb3a1cbe7d_34 false (fun _ => true) false 1 = none := rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第二十五条（节选）　商品房买卖合同载明的商品房建筑面积与房地产行政主管部门核发的房屋所有权证书载明的建筑面积不符时，以房屋所有权证书载明的建筑面积为准。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9e9379235293_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "商品房买卖合同载明的商品房建筑面积与房地产行政主管部门核发的房屋所有权证书载明的建筑面积不符时" && !excepted && (stage == 2) then some "以房屋所有权证书载明的建筑面积为准" else none
theorem rule_9e9379235293_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9e9379235293_25 s c e stage).isSome = true ↔
    s = true ∧ c "商品房买卖合同载明的商品房建筑面积与房地产行政主管部门核发的房屋所有权证书载明的建筑面积不符时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_9e9379235293_25, and_assoc, apply_ite Option.isSome]
example : check_9e9379235293_25 true (fun _ => true) false 2 = some "以房屋所有权证书载明的建筑面积为准" := rfl
example : check_9e9379235293_25 true (fun _ => false) false 2 = none := rfl
example : check_9e9379235293_25 true (fun _ => true) true 2 = none := rfl
example : check_9e9379235293_25 true (fun _ => true) false 0 = none := rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第六十四条（节选）　建设项目被撤销或者建设用地使用权被依法收回的，已取得的规划许可审批文件失效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c2f1437f4504_64 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设项目被撤销或者建设用地使用权被依法收回的" && !excepted && true then some "已取得的规划许可审批文件失效" else none
theorem rule_c2f1437f4504_64 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c2f1437f4504_64 s c e stage).isSome = true ↔
    s = true ∧ c "建设项目被撤销或者建设用地使用权被依法收回的" = true ∧ e = false := by
  simp [check_c2f1437f4504_64, and_assoc, apply_ite Option.isSome]
example : check_c2f1437f4504_64 true (fun _ => true) false 0 = some "已取得的规划许可审批文件失效" := rfl
example : check_c2f1437f4504_64 true (fun _ => false) false 0 = none := rfl
example : check_c2f1437f4504_64 true (fun _ => true) true 0 = none := rfl
example : check_c2f1437f4504_64 false (fun _ => true) false 1 = none := rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第十七条（节选）　职工或者退休人员死亡的，其基本养老保险个人账户的储存额，发给其指定的受益人或者法定继承人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8f06f2d45a09_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "职工或者退休人员死亡的" && !excepted && true then some "其基本养老保险个人账户的储存额，发给其指定的受益人或者法定继承人" else none
theorem rule_8f06f2d45a09_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8f06f2d45a09_17 s c e stage).isSome = true ↔
    s = true ∧ c "职工或者退休人员死亡的" = true ∧ e = false := by
  simp [check_8f06f2d45a09_17, and_assoc, apply_ite Option.isSome]
example : check_8f06f2d45a09_17 true (fun _ => true) false 0 = some "其基本养老保险个人账户的储存额，发给其指定的受益人或者法定继承人" := rfl
example : check_8f06f2d45a09_17 true (fun _ => false) false 0 = none := rfl
example : check_8f06f2d45a09_17 true (fun _ => true) true 0 = none := rfl
example : check_8f06f2d45a09_17 false (fun _ => true) false 1 = none := rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第二十条（节选）　用人单位和职工缴纳基本保险费满十五年的，从职工办理退休手续的次月起，按月领取基本养老金，直至死亡为止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8f06f2d45a09_20 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "用人单位和职工缴纳基本保险费满十五年的" && !excepted && true then some "从职工办理退休手续的次月起，按月领取基本养老金，直至死亡为止" else none
theorem rule_8f06f2d45a09_20 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8f06f2d45a09_20 s c e stage).isSome = true ↔
    s = true ∧ c "用人单位和职工缴纳基本保险费满十五年的" = true ∧ e = false := by
  simp [check_8f06f2d45a09_20, and_assoc, apply_ite Option.isSome]
example : check_8f06f2d45a09_20 true (fun _ => true) false 0 = some "从职工办理退休手续的次月起，按月领取基本养老金，直至死亡为止" := rfl
example : check_8f06f2d45a09_20 true (fun _ => false) false 0 = none := rfl
example : check_8f06f2d45a09_20 true (fun _ => true) true 0 = none := rfl
example : check_8f06f2d45a09_20 false (fun _ => true) false 1 = none := rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第二十二条（节选）　本条例实施之日起，用人单位和职工缴纳基本养老保险费不满十五年的，职工退休后不享受基础养老金待遇，其基本养老保险个人账户储存额一次性支付给本人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8f06f2d45a09_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本条例实施之日起，用人单位和职工缴纳基本养老保险费不满十五年的" && !excepted && true then some "职工退休后不享受基础养老金待遇，其基本养老保险个人账户储存额一次性支付给本人" else none
theorem rule_8f06f2d45a09_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8f06f2d45a09_22 s c e stage).isSome = true ↔
    s = true ∧ c "本条例实施之日起，用人单位和职工缴纳基本养老保险费不满十五年的" = true ∧ e = false := by
  simp [check_8f06f2d45a09_22, and_assoc, apply_ite Option.isSome]
example : check_8f06f2d45a09_22 true (fun _ => true) false 0 = some "职工退休后不享受基础养老金待遇，其基本养老保险个人账户储存额一次性支付给本人" := rfl
example : check_8f06f2d45a09_22 true (fun _ => false) false 0 = none := rfl
example : check_8f06f2d45a09_22 true (fun _ => true) true 0 = none := rfl
example : check_8f06f2d45a09_22 false (fun _ => true) false 1 = none := rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第四十三条（节选）　医疗保障行政部门在监督检查过程中，对涉嫌骗取基本医疗保险基金的单位和人员拒绝调查、逃匿或者转移、隐匿、销毁证据等，需要采取紧急措施的，应当及时通报公安机关，公安机关应当依法及时予以处置。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_83ad3ddb4c04_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "医疗保障行政部门在监督检查过程中，对涉嫌骗取基本医疗保险基金的单位和人员拒绝调查、逃匿或者转移、隐匿、销毁证据等，需要采取紧急措施的" && !excepted && true then some "应当及时通报公安机关，公安机关应当依法及时予以处置" else none
theorem rule_83ad3ddb4c04_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_83ad3ddb4c04_43 s c e stage).isSome = true ↔
    s = true ∧ c "医疗保障行政部门在监督检查过程中，对涉嫌骗取基本医疗保险基金的单位和人员拒绝调查、逃匿或者转移、隐匿、销毁证据等，需要采取紧急措施的" = true ∧ e = false := by
  simp [check_83ad3ddb4c04_43, and_assoc, apply_ite Option.isSome]
example : check_83ad3ddb4c04_43 true (fun _ => true) false 0 = some "应当及时通报公安机关，公安机关应当依法及时予以处置" := rfl
example : check_83ad3ddb4c04_43 true (fun _ => false) false 0 = none := rfl
example : check_83ad3ddb4c04_43 true (fun _ => true) true 0 = none := rfl
example : check_83ad3ddb4c04_43 false (fun _ => true) false 1 = none := rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第五十六条（节选）　国家工作人员在宗教事务管理中不履行职责，或者滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他责任人员依法给予处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8b3b780d39d7_56 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国家工作人员在宗教事务管理中不履行职责，或者滥用职权、玩忽职守、徇私舞弊的" && !excepted && true then some "对直接负责的主管人员和其他责任人员依法给予处理" else none
theorem rule_8b3b780d39d7_56 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8b3b780d39d7_56 s c e stage).isSome = true ↔
    s = true ∧ c "国家工作人员在宗教事务管理中不履行职责，或者滥用职权、玩忽职守、徇私舞弊的" = true ∧ e = false := by
  simp [check_8b3b780d39d7_56, and_assoc, apply_ite Option.isSome]
example : check_8b3b780d39d7_56 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他责任人员依法给予处理" := rfl
example : check_8b3b780d39d7_56 true (fun _ => false) false 0 = none := rfl
example : check_8b3b780d39d7_56 true (fun _ => true) true 0 = none := rfl
example : check_8b3b780d39d7_56 false (fun _ => true) false 1 = none := rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第五十四条（节选）　建设、施工、勘察、设计、工程监理、工程监测单位违反本条例规定，依法受到行政处罚的，将其违法行为和处理结果记入建筑市场信用信息系统。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a0e88c5e36be_54 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设、施工、勘察、设计、工程监理、工程监测单位违反本条例规定，依法受到行政处罚的" && !excepted && true then some "将其违法行为和处理结果记入建筑市场信用信息系统" else none
theorem rule_a0e88c5e36be_54 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a0e88c5e36be_54 s c e stage).isSome = true ↔
    s = true ∧ c "建设、施工、勘察、设计、工程监理、工程监测单位违反本条例规定，依法受到行政处罚的" = true ∧ e = false := by
  simp [check_a0e88c5e36be_54, and_assoc, apply_ite Option.isSome]
example : check_a0e88c5e36be_54 true (fun _ => true) false 0 = some "将其违法行为和处理结果记入建筑市场信用信息系统" := rfl
example : check_a0e88c5e36be_54 true (fun _ => false) false 0 = none := rfl
example : check_a0e88c5e36be_54 true (fun _ => true) true 0 = none := rfl
example : check_a0e88c5e36be_54 false (fun _ => true) false 1 = none := rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第三十八条（节选）　自然人、法人和非法人组织向志愿服务组织捐赠财产用于志愿服务的，依法享受税收优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b53dc4842997_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "自然人、法人和非法人组织向志愿服务组织捐赠财产用于志愿服务的" && !excepted && true then some "依法享受税收优惠" else none
theorem rule_b53dc4842997_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b53dc4842997_38 s c e stage).isSome = true ↔
    s = true ∧ c "自然人、法人和非法人组织向志愿服务组织捐赠财产用于志愿服务的" = true ∧ e = false := by
  simp [check_b53dc4842997_38, and_assoc, apply_ite Option.isSome]
example : check_b53dc4842997_38 true (fun _ => true) false 0 = some "依法享受税收优惠" := rfl
example : check_b53dc4842997_38 true (fun _ => false) false 0 = none := rfl
example : check_b53dc4842997_38 true (fun _ => true) true 0 = none := rfl
example : check_b53dc4842997_38 false (fun _ => true) false 1 = none := rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第三十六条（节选）　民办学校的举办者以不动产作为出资，因履行出资义务需要将有关不动产登记到民办学校名下的，只缴纳证照工本费和登记费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_34d0618c519f_36 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "民办学校的举办者以不动产作为出资，因履行出资义务需要将有关不动产登记到民办学校名下的" && !excepted && true then some "只缴纳证照工本费和登记费" else none
theorem rule_34d0618c519f_36 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_34d0618c519f_36 s c e stage).isSome = true ↔
    s = true ∧ c "民办学校的举办者以不动产作为出资，因履行出资义务需要将有关不动产登记到民办学校名下的" = true ∧ e = false := by
  simp [check_34d0618c519f_36, and_assoc, apply_ite Option.isSome]
example : check_34d0618c519f_36 true (fun _ => true) false 0 = some "只缴纳证照工本费和登记费" := rfl
example : check_34d0618c519f_36 true (fun _ => false) false 0 = none := rfl
example : check_34d0618c519f_36 true (fun _ => true) true 0 = none := rfl
example : check_34d0618c519f_36 false (fun _ => true) false 1 = none := rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第四十八条（节选）　兴建农业节水灌溉工程，经市人民政府财政部门会同市节水主管部门批准，在节水工程投资未收回前，减免征收水资源费。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4d01c3ceb63c_48 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "兴建农业节水灌溉工程，经市人民政府财政部门会同市节水主管部门批准，在节水工程投资未收回前" && !excepted && (stage == 1) then some "减免征收水资源费" else none
theorem rule_4d01c3ceb63c_48 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4d01c3ceb63c_48 s c e stage).isSome = true ↔
    s = true ∧ c "兴建农业节水灌溉工程，经市人民政府财政部门会同市节水主管部门批准，在节水工程投资未收回前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_4d01c3ceb63c_48, and_assoc, apply_ite Option.isSome]
example : check_4d01c3ceb63c_48 true (fun _ => true) false 1 = some "减免征收水资源费" := rfl
example : check_4d01c3ceb63c_48 true (fun _ => false) false 1 = none := rfl
example : check_4d01c3ceb63c_48 true (fun _ => true) true 1 = none := rfl
example : check_4d01c3ceb63c_48 true (fun _ => true) false 0 = none := rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第十五条（节选）　荣获天津市见义勇为模范荣誉称号，以及被国家有关部委授予全国见义勇为荣誉称号的，享受市级劳动模范待遇。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_43572fc1f7f1_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "荣获天津市见义勇为模范荣誉称号，以及被国家有关部委授予全国见义勇为荣誉称号的" && !excepted && true then some "享受市级劳动模范待遇" else none
theorem rule_43572fc1f7f1_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_43572fc1f7f1_15 s c e stage).isSome = true ↔
    s = true ∧ c "荣获天津市见义勇为模范荣誉称号，以及被国家有关部委授予全国见义勇为荣誉称号的" = true ∧ e = false := by
  simp [check_43572fc1f7f1_15, and_assoc, apply_ite Option.isSome]
example : check_43572fc1f7f1_15 true (fun _ => true) false 0 = some "享受市级劳动模范待遇" := rfl
example : check_43572fc1f7f1_15 true (fun _ => false) false 0 = none := rfl
example : check_43572fc1f7f1_15 true (fun _ => true) true 0 = none := rfl
example : check_43572fc1f7f1_15 false (fun _ => true) false 1 = none := rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第三十二条（节选）　市场监督管理部门查处计量违法案件时，可以询问有关当事人和证人，进入生产、经营场地和产（商）品存放地检查，要求当事人提供有关资料，在违法物品或者证据可能转移、灭失的情况下，经市或者区市场监督管理部门负责人批准可以采取封存、扣押的临时措施。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7a93d9ae69e7_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市场监督管理部门查处计量违法案件时" && !excepted && (stage == 2) then some "可以询问有关当事人和证人，进入生产、经营场地和产（商）品存放地检查，要求当事人提供有关资料，在违法物品或者证据可能转移、灭失的情况下，经市或者区市场监督管理部门负责人批准可以采取封存、扣押的临时措施" else none
theorem rule_7a93d9ae69e7_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7a93d9ae69e7_32 s c e stage).isSome = true ↔
    s = true ∧ c "市场监督管理部门查处计量违法案件时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_7a93d9ae69e7_32, and_assoc, apply_ite Option.isSome]
example : check_7a93d9ae69e7_32 true (fun _ => true) false 2 = some "可以询问有关当事人和证人，进入生产、经营场地和产（商）品存放地检查，要求当事人提供有关资料，在违法物品或者证据可能转移、灭失的情况下，经市或者区市场监督管理部门负责人批准可以采取封存、扣押的临时措施" := rfl
example : check_7a93d9ae69e7_32 true (fun _ => false) false 2 = none := rfl
example : check_7a93d9ae69e7_32 true (fun _ => true) true 2 = none := rfl
example : check_7a93d9ae69e7_32 true (fun _ => true) false 0 = none := rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第五十四条（节选）　本市各级人民政府、公安机关交通管理部门和其他负有监督管理职责的部门在道路交通安全工作中滥用职权、玩忽职守、徇私舞弊或者有其他违法行为的，对直接负责的主管人员和其他直接责任人员依法给予处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a97898b6f428_54 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本市各级人民政府、公安机关交通管理部门和其他负有监督管理职责的部门在道路交通安全工作中滥用职权、玩忽职守、徇私舞弊或者有其他违法行为的" && !excepted && true then some "对直接负责的主管人员和其他直接责任人员依法给予处理" else none
theorem rule_a97898b6f428_54 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a97898b6f428_54 s c e stage).isSome = true ↔
    s = true ∧ c "本市各级人民政府、公安机关交通管理部门和其他负有监督管理职责的部门在道路交通安全工作中滥用职权、玩忽职守、徇私舞弊或者有其他违法行为的" = true ∧ e = false := by
  simp [check_a97898b6f428_54, and_assoc, apply_ite Option.isSome]
example : check_a97898b6f428_54 true (fun _ => true) false 0 = some "对直接负责的主管人员和其他直接责任人员依法给予处理" := rfl
example : check_a97898b6f428_54 true (fun _ => false) false 0 = none := rfl
example : check_a97898b6f428_54 true (fun _ => true) true 0 = none := rfl
example : check_a97898b6f428_54 false (fun _ => true) false 1 = none := rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第六十条（节选）　行人、非机动车驾驶人和乘车人违反道路交通安全法律、法规，行为轻微并及时纠正，没有造成危害后果，当事人自愿参加公安机关交通管理部门组织的道路交通安全公益活动或者道路交通安全法律、法规教育等活动的，可以依法从轻、减轻或者免予处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a97898b6f428_60 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行人、非机动车驾驶人和乘车人违反道路交通安全法律、法规，行为轻微并及时纠正，没有造成危害后果，当事人自愿参加公安机关交通管理部门组织的道路交通安全公益活动或者道路交通安全法律、法规教育等活动的" && !excepted && true then some "可以依法从轻、减轻或者免予处罚" else none
theorem rule_a97898b6f428_60 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a97898b6f428_60 s c e stage).isSome = true ↔
    s = true ∧ c "行人、非机动车驾驶人和乘车人违反道路交通安全法律、法规，行为轻微并及时纠正，没有造成危害后果，当事人自愿参加公安机关交通管理部门组织的道路交通安全公益活动或者道路交通安全法律、法规教育等活动的" = true ∧ e = false := by
  simp [check_a97898b6f428_60, and_assoc, apply_ite Option.isSome]
example : check_a97898b6f428_60 true (fun _ => true) false 0 = some "可以依法从轻、减轻或者免予处罚" := rfl
example : check_a97898b6f428_60 true (fun _ => false) false 0 = none := rfl
example : check_a97898b6f428_60 true (fun _ => true) true 0 = none := rfl
example : check_a97898b6f428_60 false (fun _ => true) false 1 = none := rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第三十一条（节选）　公安机关接到举报或者发现未成年人有严重不良行为的，应当及时制止，依法调查处理，并可以责令其父母或者其他监护人消除或者减轻违法后果，采取措施严加管教。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7748fcb17c58_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "公安机关接到举报或者发现未成年人有严重不良行为的" && !excepted && true then some "应当及时制止，依法调查处理，并可以责令其父母或者其他监护人消除或者减轻违法后果，采取措施严加管教" else none
theorem rule_7748fcb17c58_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7748fcb17c58_31 s c e stage).isSome = true ↔
    s = true ∧ c "公安机关接到举报或者发现未成年人有严重不良行为的" = true ∧ e = false := by
  simp [check_7748fcb17c58_31, and_assoc, apply_ite Option.isSome]
example : check_7748fcb17c58_31 true (fun _ => true) false 0 = some "应当及时制止，依法调查处理，并可以责令其父母或者其他监护人消除或者减轻违法后果，采取措施严加管教" := rfl
example : check_7748fcb17c58_31 true (fun _ => false) false 0 = none := rfl
example : check_7748fcb17c58_31 true (fun _ => true) true 0 = none := rfl
example : check_7748fcb17c58_31 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
