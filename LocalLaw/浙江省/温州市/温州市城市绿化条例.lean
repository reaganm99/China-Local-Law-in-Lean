import Std

/-
《温州市城市绿化条例》第10条第一款第一至三项（2017年10月31日市人大常委会通过，2017年11月30日省人大常委会批准）
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
建模范围　温瑞塘河保护区内，骨干、重要、一般河道两岸公共绿地的通常标准依次是每侧至少 30、10、5 米。
市人大常委会公报 https://zjjcmspublic.oss-cn-hangzhou-zwynet-d01-a.internet.cloud.zj.gov.cn/jcms_files/jcms1/web1935/site/attach/0/63e6b8f3ce97440a97538b13dee914ec.pdf#page=151
只考察温瑞塘河保护区，已经排除历史文化风貌区域、安全需要等特殊情况。
河道等级由外部认定。每一侧的适用宽度用整数厘米精确输入，不把平均宽度当成每侧宽度。
-/

namespace LocalLaw.«温州市».«河岸绿化»

/- 原文 · 第十条（全条）
第十条　除历史文化风貌区域、安全需要等特殊情况以外，温瑞塘河保护区内一般应当按照下列标准建设公共绿地：
（一）温瑞塘河骨干河道沿岸每侧不少于三十米；
（二）温瑞塘河重要河道沿岸每侧不少于十米；
（三）温瑞塘河一般河道沿岸每侧不少于五米。
其他河道两侧公共绿地建设标准由市、县（市、区）人民政府规定。
鼓励城市主干道沿线和河道两侧单位实施开放式绿化。
-/
inductive Channel where
  | main | important | ordinary

def minimumCm : Channel → Nat
  | .main => 3000
  | .important => 1000
  | .ordinary => 500

def bothBanks (kind : Channel) (a b : Nat) : Prop :=
  minimumCm kind ≤ a ∧ minimumCm kind ≤ b

theorem narrowerBank (kind : Channel) (a b : Nat) :
    bothBanks kind a b ↔ minimumCm kind ≤ min a b := by
  unfold bothBanks
  omega

example : ¬ bothBanks .main 2900 3100 := by unfold bothBanks minimumCm; simp
example : bothBanks .ordinary 500 501 := by unfold bothBanks minimumCm; simp

end LocalLaw.«温州市».«河岸绿化»
