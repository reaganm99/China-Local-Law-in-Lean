import Std

/- 只检查引用的处理分支。由外部确认主体、行为、前置条件、是否裁量并已选择该分支，同一案件的认定以核实记录为准。
   尚不构成犯罪须有否定结论，未决不等同于否定。并列动作分别核实。限期命令应含期限，另核期限是否合法。
   明示“依法”时须有相应依据。处理记录不表示当事人已经改正或已获最终裁判，本定义不推断完整责任。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第十四条（节选）　依法给予行政处分
责任承担和处理环节的核对
-/
def remedy_5381e953ac77_14 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "行政处分记录" = some true ∧ fact "行政处分有法律依据" = some true)
theorem rule_5381e953ac77_14 (branch : Bool) (fact : String → Option Bool) :
    remedy_5381e953ac77_14 branch fact = true ↔ branch = true ∧ fact "行政处分记录" = some true ∧ fact "行政处分有法律依据" = some true := by simp [remedy_5381e953ac77_14]
example : remedy_5381e953ac77_14 true (fun _ => some true) = true := by decide
example : remedy_5381e953ac77_14 false (fun _ => some true) = false := by decide
example : remedy_5381e953ac77_14 true (fun _ => some false) = false := by decide
example : remedy_5381e953ac77_14 true (fun _ => none) = false := by decide
example : remedy_5381e953ac77_14 true (fun name => if name == "行政处分有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第四十条（节选）　责令限期改正
责任承担和处理环节的核对
-/
def remedy_1f71c0aa5ab6_40 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true)
theorem rule_1f71c0aa5ab6_40 (branch : Bool) (fact : String → Option Bool) :
    remedy_1f71c0aa5ab6_40 branch fact = true ↔ branch = true ∧ fact "限期改正命令记录" = some true ∧ fact "限期改正命令载明期限" = some true := by simp [remedy_1f71c0aa5ab6_40]
example : remedy_1f71c0aa5ab6_40 true (fun _ => some true) = true := by decide
example : remedy_1f71c0aa5ab6_40 false (fun _ => some true) = false := by decide
example : remedy_1f71c0aa5ab6_40 true (fun _ => some false) = false := by decide
example : remedy_1f71c0aa5ab6_40 true (fun _ => none) = false := by decide
example : remedy_1f71c0aa5ab6_40 true (fun name => if name == "限期改正命令载明期限" then none else (fun _ => some true) name) = false := by decide

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第四十二条（节选）　依法追究刑事责任
责任承担和处理环节的核对
-/
def remedy_1f71c0aa5ab6_42 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true)
theorem rule_1f71c0aa5ab6_42 (branch : Bool) (fact : String → Option Bool) :
    remedy_1f71c0aa5ab6_42 branch fact = true ↔ branch = true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true := by simp [remedy_1f71c0aa5ab6_42]
example : remedy_1f71c0aa5ab6_42 true (fun _ => some true) = true := by decide
example : remedy_1f71c0aa5ab6_42 false (fun _ => some true) = false := by decide
example : remedy_1f71c0aa5ab6_42 true (fun _ => some false) = false := by decide
example : remedy_1f71c0aa5ab6_42 true (fun _ => none) = false := by decide
example : remedy_1f71c0aa5ab6_42 true (fun name => if name == "追究刑事责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第四十三条（节选）　依法追究刑事责任
责任承担和处理环节的核对
-/
def remedy_1f71c0aa5ab6_43 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true)
theorem rule_1f71c0aa5ab6_43 (branch : Bool) (fact : String → Option Bool) :
    remedy_1f71c0aa5ab6_43 branch fact = true ↔ branch = true ∧ fact "追究刑事责任记录" = some true ∧ fact "追究刑事责任有法律依据" = some true := by simp [remedy_1f71c0aa5ab6_43]
example : remedy_1f71c0aa5ab6_43 true (fun _ => some true) = true := by decide
example : remedy_1f71c0aa5ab6_43 false (fun _ => some true) = false := by decide
example : remedy_1f71c0aa5ab6_43 true (fun _ => some false) = false := by decide
example : remedy_1f71c0aa5ab6_43 true (fun _ => none) = false := by decide
example : remedy_1f71c0aa5ab6_43 true (fun name => if name == "追究刑事责任有法律依据" then none else (fun _ => some true) name) = false := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第二十二条（节选）　给予行政处分
责任承担和处理环节的核对
-/
def remedy_6a34983e078d_22 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "行政处分记录" = some true)
theorem rule_6a34983e078d_22 (branch : Bool) (fact : String → Option Bool) :
    remedy_6a34983e078d_22 branch fact = true ↔ branch = true ∧ fact "行政处分记录" = some true := by simp [remedy_6a34983e078d_22]
example : remedy_6a34983e078d_22 true (fun _ => some true) = true := by decide
example : remedy_6a34983e078d_22 false (fun _ => some true) = false := by decide
example : remedy_6a34983e078d_22 true (fun _ => some false) = false := by decide
example : remedy_6a34983e078d_22 true (fun _ => none) = false := by decide

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第五十二条（节选）　依法承担赔偿责任
责任承担和处理环节的核对
-/
def remedy_0256bb63654b_52 (branch : Bool) (fact : String → Option Bool) : Bool :=
  decide (branch = true ∧ fact "承担赔偿责任记录" = some true ∧ fact "承担赔偿责任有法律依据" = some true)
theorem rule_0256bb63654b_52 (branch : Bool) (fact : String → Option Bool) :
    remedy_0256bb63654b_52 branch fact = true ↔ branch = true ∧ fact "承担赔偿责任记录" = some true ∧ fact "承担赔偿责任有法律依据" = some true := by simp [remedy_0256bb63654b_52]
example : remedy_0256bb63654b_52 true (fun _ => some true) = true := by decide
example : remedy_0256bb63654b_52 false (fun _ => some true) = false := by decide
example : remedy_0256bb63654b_52 true (fun _ => some false) = false := by decide
example : remedy_0256bb63654b_52 true (fun _ => none) = false := by decide
example : remedy_0256bb63654b_52 true (fun name => if name == "承担赔偿责任有法律依据" then none else (fun _ => some true) name) = false := by decide

end LocalLaw.Supplement
