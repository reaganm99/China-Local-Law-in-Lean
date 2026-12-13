import Std

/- 只译条款并列提到的两类主体。保留左、右两个位置，分别核实同一主体是否属于这一类。
   核对表须先结合辖区、限定词、上下文和例外。未核实的身份记为 none，不等同于明确不具备。
   两项可同时成立。列出的主体未必承担同一角色，不推断所列两类已穷尽全部主体，
   也不将涉及多个主体的共同活动解释成一方即可进行。 -/
namespace LocalLaw.Supplement

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第十二条（节选）　居民、单位
地方条款列举的两类主体及其身份归属
-/
def listedBodies_a52e78b2d8da_12 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "居民", check who "单位")
theorem rule_a52e78b2d8da_12 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_a52e78b2d8da_12 i r = (some true, some false) ↔
      r i "居民" = some true ∧ r i "单位" = some false := by simp [listedBodies_a52e78b2d8da_12]
example : listedBodies_a52e78b2d8da_12 2 (fun i s => some (i == 2 && s == "居民")) = (some true, some false) := by decide
example : listedBodies_a52e78b2d8da_12 2 (fun _ s => some (s == "单位")) = (some false, some true) := by decide
example : listedBodies_a52e78b2d8da_12 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_a52e78b2d8da_12 2 (fun _ s => if s == "居民" then some true else none) = (some true, none) := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第六条（节选）　主任委员、副主任委员
地方条款列举的两类主体及其身份归属
-/
def listedBodies_3f7a809d3a08_6 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "主任委员", check who "副主任委员")
theorem rule_3f7a809d3a08_6 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_3f7a809d3a08_6 i r = (some true, some false) ↔
      r i "主任委员" = some true ∧ r i "副主任委员" = some false := by simp [listedBodies_3f7a809d3a08_6]
example : listedBodies_3f7a809d3a08_6 2 (fun i s => some (i == 2 && s == "主任委员")) = (some true, some false) := by decide
example : listedBodies_3f7a809d3a08_6 2 (fun _ s => some (s == "副主任委员")) = (some false, some true) := by decide
example : listedBodies_3f7a809d3a08_6 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_3f7a809d3a08_6 2 (fun _ s => if s == "主任委员" then some true else none) = (some true, none) := by decide

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第三十九条（节选）　主任、副主任
地方条款列举的两类主体及其身份归属
-/
def listedBodies_3f7a809d3a08_39 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "主任", check who "副主任")
theorem rule_3f7a809d3a08_39 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_3f7a809d3a08_39 i r = (some true, some false) ↔
      r i "主任" = some true ∧ r i "副主任" = some false := by simp [listedBodies_3f7a809d3a08_39]
example : listedBodies_3f7a809d3a08_39 2 (fun i s => some (i == 2 && s == "主任")) = (some true, some false) := by decide
example : listedBodies_3f7a809d3a08_39 2 (fun _ s => some (s == "副主任")) = (some false, some true) := by decide
example : listedBodies_3f7a809d3a08_39 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_3f7a809d3a08_39 2 (fun _ s => if s == "主任" then some true else none) = (some true, none) := by decide

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第九条（节选）　办事机构、工作机构
地方条款列举的两类主体及其身份归属
-/
def listedBodies_896b435b3e96_9 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "办事机构", check who "工作机构")
theorem rule_896b435b3e96_9 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_896b435b3e96_9 i r = (some true, some false) ↔
      r i "办事机构" = some true ∧ r i "工作机构" = some false := by simp [listedBodies_896b435b3e96_9]
example : listedBodies_896b435b3e96_9 2 (fun i s => some (i == 2 && s == "办事机构")) = (some true, some false) := by decide
example : listedBodies_896b435b3e96_9 2 (fun _ s => some (s == "工作机构")) = (some false, some true) := by decide
example : listedBodies_896b435b3e96_9 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_896b435b3e96_9 2 (fun _ s => if s == "办事机构" then some true else none) = (some true, none) := by decide

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第四十一条（节选）　研究开发机构、高等院校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_4624ad00a18e_41 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "研究开发机构", check who "高等院校")
theorem rule_4624ad00a18e_41 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_4624ad00a18e_41 i r = (some true, some false) ↔
      r i "研究开发机构" = some true ∧ r i "高等院校" = some false := by simp [listedBodies_4624ad00a18e_41]
example : listedBodies_4624ad00a18e_41 2 (fun i s => some (i == 2 && s == "研究开发机构")) = (some true, some false) := by decide
example : listedBodies_4624ad00a18e_41 2 (fun _ s => some (s == "高等院校")) = (some false, some true) := by decide
example : listedBodies_4624ad00a18e_41 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_4624ad00a18e_41 2 (fun _ s => if s == "研究开发机构" then some true else none) = (some true, none) := by decide

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第二十六条（节选）　人民检察院或者人民法院
地方条款列举的两类主体及其身份归属
-/
def listedBodies_b609e7393bec_26 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "人民检察院", check who "人民法院")
theorem rule_b609e7393bec_26 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_b609e7393bec_26 i r = (some true, some false) ↔
      r i "人民检察院" = some true ∧ r i "人民法院" = some false := by simp [listedBodies_b609e7393bec_26]
example : listedBodies_b609e7393bec_26 2 (fun i s => some (i == 2 && s == "人民检察院")) = (some true, some false) := by decide
example : listedBodies_b609e7393bec_26 2 (fun _ s => some (s == "人民法院")) = (some false, some true) := by decide
example : listedBodies_b609e7393bec_26 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_b609e7393bec_26 2 (fun _ s => if s == "人民检察院" then some true else none) = (some true, none) := by decide

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第七条（节选）　农业技术推广机构与农业科研单位
地方条款列举的两类主体及其身份归属
-/
def listedBodies_d713a09afa9a_7 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "农业技术推广机构", check who "农业科研单位")
theorem rule_d713a09afa9a_7 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_d713a09afa9a_7 i r = (some true, some false) ↔
      r i "农业技术推广机构" = some true ∧ r i "农业科研单位" = some false := by simp [listedBodies_d713a09afa9a_7]
example : listedBodies_d713a09afa9a_7 2 (fun i s => some (i == 2 && s == "农业技术推广机构")) = (some true, some false) := by decide
example : listedBodies_d713a09afa9a_7 2 (fun _ s => some (s == "农业科研单位")) = (some false, some true) := by decide
example : listedBodies_d713a09afa9a_7 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_d713a09afa9a_7 2 (fun _ s => if s == "农业技术推广机构" then some true else none) = (some true, none) := by decide

/- 《吉林省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3f841a727ef
原文节选
第十条（节选）　公安机关或者有关部门
地方条款列举的两类主体及其身份归属
-/
def listedBodies_78b7ebe0ec96_10 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "公安机关", check who "有关部门")
theorem rule_78b7ebe0ec96_10 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_78b7ebe0ec96_10 i r = (some true, some false) ↔
      r i "公安机关" = some true ∧ r i "有关部门" = some false := by simp [listedBodies_78b7ebe0ec96_10]
example : listedBodies_78b7ebe0ec96_10 2 (fun i s => some (i == 2 && s == "公安机关")) = (some true, some false) := by decide
example : listedBodies_78b7ebe0ec96_10 2 (fun _ s => some (s == "有关部门")) = (some false, some true) := by decide
example : listedBodies_78b7ebe0ec96_10 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_78b7ebe0ec96_10 2 (fun _ s => if s == "公安机关" then some true else none) = (some true, none) := by decide

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第二十条（节选）　广播电台、电视台
地方条款列举的两类主体及其身份归属
-/
def listedBodies_2a25dc7ad2b1_20 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "广播电台", check who "电视台")
theorem rule_2a25dc7ad2b1_20 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_2a25dc7ad2b1_20 i r = (some true, some false) ↔
      r i "广播电台" = some true ∧ r i "电视台" = some false := by simp [listedBodies_2a25dc7ad2b1_20]
example : listedBodies_2a25dc7ad2b1_20 2 (fun i s => some (i == 2 && s == "广播电台")) = (some true, some false) := by decide
example : listedBodies_2a25dc7ad2b1_20 2 (fun _ s => some (s == "电视台")) = (some false, some true) := by decide
example : listedBodies_2a25dc7ad2b1_20 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_2a25dc7ad2b1_20 2 (fun _ s => if s == "广播电台" then some true else none) = (some true, none) := by decide

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第三十九条（节选）　公安机关、人民检察院
地方条款列举的两类主体及其身份归属
-/
def listedBodies_b606c4ec4455_39 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "公安机关", check who "人民检察院")
theorem rule_b606c4ec4455_39 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_b606c4ec4455_39 i r = (some true, some false) ↔
      r i "公安机关" = some true ∧ r i "人民检察院" = some false := by simp [listedBodies_b606c4ec4455_39]
example : listedBodies_b606c4ec4455_39 2 (fun i s => some (i == 2 && s == "公安机关")) = (some true, some false) := by decide
example : listedBodies_b606c4ec4455_39 2 (fun _ s => some (s == "人民检察院")) = (some false, some true) := by decide
example : listedBodies_b606c4ec4455_39 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_b606c4ec4455_39 2 (fun _ s => if s == "公安机关" then some true else none) = (some true, none) := by decide

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第五十条（节选）　监察机关、审判机关
地方条款列举的两类主体及其身份归属
-/
def listedBodies_a981f432ac65_50 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "监察机关", check who "审判机关")
theorem rule_a981f432ac65_50 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_a981f432ac65_50 i r = (some true, some false) ↔
      r i "监察机关" = some true ∧ r i "审判机关" = some false := by simp [listedBodies_a981f432ac65_50]
example : listedBodies_a981f432ac65_50 2 (fun i s => some (i == 2 && s == "监察机关")) = (some true, some false) := by decide
example : listedBodies_a981f432ac65_50 2 (fun _ s => some (s == "审判机关")) = (some false, some true) := by decide
example : listedBodies_a981f432ac65_50 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_a981f432ac65_50 2 (fun _ s => if s == "监察机关" then some true else none) = (some true, none) := by decide

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第四十七条（节选）　科学技术研究开发机构、高等学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_513a1b55672b_47 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科学技术研究开发机构", check who "高等学校")
theorem rule_513a1b55672b_47 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_513a1b55672b_47 i r = (some true, some false) ↔
      r i "科学技术研究开发机构" = some true ∧ r i "高等学校" = some false := by simp [listedBodies_513a1b55672b_47]
example : listedBodies_513a1b55672b_47 2 (fun i s => some (i == 2 && s == "科学技术研究开发机构")) = (some true, some false) := by decide
example : listedBodies_513a1b55672b_47 2 (fun _ s => some (s == "高等学校")) = (some false, some true) := by decide
example : listedBodies_513a1b55672b_47 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_513a1b55672b_47 2 (fun _ s => if s == "科学技术研究开发机构" then some true else none) = (some true, none) := by decide

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第六十五条（节选）　科学技术研究开发机构、高等学校
地方条款列举的两类主体及其身份归属
-/
def listedBodies_513a1b55672b_65 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "科学技术研究开发机构", check who "高等学校")
theorem rule_513a1b55672b_65 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_513a1b55672b_65 i r = (some true, some false) ↔
      r i "科学技术研究开发机构" = some true ∧ r i "高等学校" = some false := by simp [listedBodies_513a1b55672b_65]
example : listedBodies_513a1b55672b_65 2 (fun i s => some (i == 2 && s == "科学技术研究开发机构")) = (some true, some false) := by decide
example : listedBodies_513a1b55672b_65 2 (fun _ s => some (s == "高等学校")) = (some false, some true) := by decide
example : listedBodies_513a1b55672b_65 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_513a1b55672b_65 2 (fun _ s => if s == "科学技术研究开发机构" then some true else none) = (some true, none) := by decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第十五条（节选）　行政机关与司法机关
地方条款列举的两类主体及其身份归属
-/
def listedBodies_bf93147cfd79_15 (who : Nat) (check : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (check who "行政机关", check who "司法机关")
theorem rule_bf93147cfd79_15 (i : Nat) (r : Nat → String → Option Bool) :
    listedBodies_bf93147cfd79_15 i r = (some true, some false) ↔
      r i "行政机关" = some true ∧ r i "司法机关" = some false := by simp [listedBodies_bf93147cfd79_15]
example : listedBodies_bf93147cfd79_15 2 (fun i s => some (i == 2 && s == "行政机关")) = (some true, some false) := by decide
example : listedBodies_bf93147cfd79_15 2 (fun _ s => some (s == "司法机关")) = (some false, some true) := by decide
example : listedBodies_bf93147cfd79_15 3 (fun i _ => some (i == 2)) = (some false, some false) := by decide
example : listedBodies_bf93147cfd79_15 2 (fun _ s => if s == "行政机关" then some true else none) = (some true, none) := by decide

end LocalLaw.Supplement
